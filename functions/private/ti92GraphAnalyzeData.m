%=============================================================================
function [ok, text, point] = ti92GraphAnalyzeData(expression, xmin, xmax, command)
  point = [];
  try
    if ~isscalar(xmin) || ~isscalar(xmax) || ~isfinite(xmin) || ...
        ~isfinite(xmax) || xmin >= xmax
      error('calculator:Ti:graphWindow', 'Graph bounds must be finite and increasing.');
    end
    fn = @(x) ti92GraphExpressionValue(expression, x);
    if strcmp(command, 'zero')
      location = ti92FindGraphRoot(fn, xmin, xmax, (xmin + xmax) / 2);
      point = [location fn(location)];
    elseif strcmp(command, 'minimum')
      point = ti92FindGraphExtremum(fn, xmin, xmax, 'minimum');
    elseif strcmp(command, 'maximum')
      point = ti92FindGraphExtremum(fn, xmin, xmax, 'maximum');
    elseif strcmp(command, 'inflection')
      point = ti92FindGraphInflection(fn, xmin, xmax);
    else
      error('calculator:Ti:graphAnalysis', 'Unknown graph analysis: %s', command);
    end
    text = sprintf('%s: x = %.12g, y = %.12g', command, point(1), point(2));
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
