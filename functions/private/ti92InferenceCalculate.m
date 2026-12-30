%=============================================================================
function [ok, text, result] = ti92InferenceCalculate(xText, yText, mode, alpha, parameterText)
  result = [];
  if nargin < 5
    parameterText = '[]';
  end
  try
    x = eval(char(xText));
    y = eval(char(yText));
    parameters = eval(char(parameterText));
    if ~isscalar(alpha) || alpha <= 0 || alpha >= 1
      error('calculator:Ti:alpha', 'Alpha must be between 0 and 1.');
    end
    mode = char(mode);
    if strcmp(mode, 'One-sample t')
      x = x(:);
      y = y(:);
      if ~isscalar(y)
        error('calculator:Ti:testTarget', 'Y data must contain the tested mean.');
      end
      [h, p, ci, stats] = ttest(x, y, 'Alpha', alpha);
      result = [h; p; ci(:); stats.tstat; stats.df];
      text = ti92TestText(h, p, ci, 't', stats.tstat, stats.df);
    elseif strcmp(mode, 'Two-sample t')
      x = x(:);
      y = y(:);
      [h, p, ci, stats] = ttest2(x, y, 'Alpha', alpha, 'Vartype', 'unequal');
      result = [h; p; ci(:); stats.tstat; stats.df];
      text = ti92TestText(h, p, ci, 't', stats.tstat, stats.df);
    elseif strcmp(mode, 'Paired t')
      x = x(:);
      y = y(:);
      [h, p, ci, stats] = ttest(x, y, 'Alpha', alpha);
      result = [h; p; ci(:); stats.tstat; stats.df];
      text = ti92TestText(h, p, ci, 't', stats.tstat, stats.df);
    elseif strcmp(mode, 'Variance ratio')
      x = x(:);
      y = y(:);
      [h, p, ci, stats] = vartest2(x, y, 'Alpha', alpha);
      result = [h; p; ci(:); stats.fstat; stats.df1; stats.df2];
      text = sprintf(['h = %d\np = %.12g\nCI = %s\nF = %.12g\n', ...
      'df1 = %.12g, df2 = %.12g'], h, p, ti92FormatValue(ci), ...
      stats.fstat, stats.df1, stats.df2);
    elseif strcmp(mode, 'Correlation')
      x = x(:);
      y = y(:);
      [h, p, r, df] = ti92CorrelationTest(x, y, alpha);
      result = [h; p; r; df];
      text = sprintf('h = %d\np = %.12g\nr = %.12g\ndf = %d', h, p, r, df);
    elseif strcmp(mode, 'One-way ANOVA')
      x = x(:);
      y = y(:);
      [p, table] = anova1(x, y, 'off');
      h = p < alpha;
      fStatistic = table{2, 5};
      result = [h; p; fStatistic];
      text = sprintf('h = %d\np = %.12g\nF = %.12g', h, p, fStatistic);
    elseif any(strcmp(mode, {'One-sample z', 'Two-sample z'}))
      [result, text] = ti92ZInference(x, y, mode, parameters, alpha);
    elseif any(strcmp(mode, {'One-proportion z', 'Two-proportion z'}))
      [result, text] = ti92ProportionInference(x, y, mode, parameters, alpha);
    elseif strcmp(mode, 'Mean t interval')
      [result, text] = ti92MeanTInterval(x, alpha);
    elseif any(strcmp(mode, {'Chi-square GOF', 'Chi-square independence'}))
      [result, text] = ti92ChiSquareInference(x, y, mode, alpha);
    else
      error('calculator:Ti:inferenceMode', 'Unknown inference mode: %s', mode);
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function text = ti92TestText(h, p, ci, statisticName, statistic, df)
  text = sprintf(['h = %d\np = %.12g\nCI = %s\n%s = %.12g\ndf = %.12g'], ...
  h, p, ti92FormatValue(ci), statisticName, statistic, df);
end

function [h, p, r, df] = ti92CorrelationTest(x, y, alpha)
  valid = ~isnan(x) & ~isnan(y);
  x = x(valid);
  y = y(valid);
  if numel(x) ~= numel(y) || numel(x) < 3
    error('calculator:Ti:dataSizeCorrelationRequiresAtLeast', 'Correlation requires at least three paired values.');
  end
  matrix = corrcoef(x, y);
  r = matrix(1, 2);
  df = numel(x) - 2;
  if abs(r) == 1
    p = 0;
  else
    statistic = r * sqrt(df / (1 - r^2));
    p = 2 * tcdf(-abs(statistic), df);
  end
  h = p < alpha;
end
%=============================================================================
