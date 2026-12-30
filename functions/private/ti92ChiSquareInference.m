%=============================================================================
function [result, text] = ti92ChiSquareInference(x, y, mode, alpha)
  if strcmp(mode, 'Chi-square GOF')
    observed = ti92CountVector(x, 'Observed');
    expected = ti92CountVector(y, 'Expected');
    if numel(observed) ~= numel(expected) || numel(observed) < 2 || any(expected <= 0)
      error('calculator:Ti:chiSquareSize', 'Observed and expected data must have matching positive category counts.');
    end
    if abs(sum(expected) - 1) <= 1e-10
      expected = expected * sum(observed);
    end
    tolerance = 1e-10 * max(1, sum(observed));
    if abs(sum(observed) - sum(expected)) > tolerance
      error('calculator:Ti:chiSquareTotal', 'Expected counts must sum to the observed total, or sum to 1.');
    end
    statistic = sum((observed - expected).^2 ./ expected);
    degreesFreedom = numel(observed) - 1;
  else
    if ~isnumeric(x) || ~isreal(x) || ndims(x) ~= 2 || ...
        size(x, 1) < 2 || size(x, 2) < 2 || any(~isfinite(x(:))) || any(x(:) < 0)
      error('calculator:Ti:contingencyTableXFiniteNonnegativeContingency', 'X must be a finite nonnegative contingency matrix with at least two rows and columns.');
    end
    rowTotals = sum(x, 2);
    columnTotals = sum(x, 1);
    total = sum(rowTotals);
    if total <= 0 || any(rowTotals == 0) || any(columnTotals == 0)
      error('calculator:Ti:contingencyTableEveryContingencyTableRow', 'Every contingency-table row and column must have a positive total.');
    end
    expected = rowTotals * columnTotals / total;
    statistic = sum(sum((x - expected).^2 ./ expected));
    degreesFreedom = (size(x, 1) - 1) * (size(x, 2) - 1);
  end
  p = max(0, min(1, 1 - chi2cdf(statistic, degreesFreedom)));
  h = p < alpha;
  result = [h; p; statistic; degreesFreedom];
  text = sprintf('h = %d\np = %.12g\nchi2 = %.12g\ndf = %d', ...
  h, p, statistic, degreesFreedom);
end

function counts = ti92CountVector(counts, name)
  if ~isnumeric(counts) || ~isreal(counts)
    error('calculator:Ti:chiSquareCountsSCountsRealNumeric', '%s counts must be real numeric values.', name);
  end
  counts = counts(:);
  if isempty(counts) || any(~isfinite(counts)) || any(counts < 0)
    error('calculator:Ti:chiSquareCountsSCountsFiniteNonnegative', '%s counts must be finite and nonnegative.', name);
  end
end
%=============================================================================
