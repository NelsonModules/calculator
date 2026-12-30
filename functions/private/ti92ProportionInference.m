%=============================================================================
function [result, text] = ti92ProportionInference(x, y, mode, parameters, alpha)
  [successX, totalX] = ti92ProportionCounts(x, 'X');
  proportionX = successX / totalX;
  critical = norminv(1 - alpha / 2);
  if strcmp(mode, 'One-proportion z')
    if ~isscalar(parameters) || ~isfinite(parameters) || parameters <= 0 || parameters >= 1
      error('calculator:Ti:proportionParameter', 'One-proportion z requires a tested proportion between 0 and 1.');
    end
    standardError = sqrt(parameters * (1 - parameters) / totalX);
    z = (proportionX - parameters) / standardError;
    ci = ti92WilsonInterval(proportionX, totalX, critical);
    estimates = proportionX;
  else
    [successY, totalY] = ti92ProportionCounts(y, 'Y');
    proportionY = successY / totalY;
    pooled = (successX + successY) / (totalX + totalY);
    standardError = sqrt(pooled * (1 - pooled) * (1 / totalX + 1 / totalY));
    if standardError == 0
      z = 0;
    else
      z = (proportionX - proportionY) / standardError;
    end
    intervalError = sqrt(proportionX * (1 - proportionX) / totalX + ...
    proportionY * (1 - proportionY) / totalY);
    estimate = proportionX - proportionY;
    ci = estimate + [-1 1] * critical * intervalError;
    estimates = [proportionX proportionY];
  end
  p = min(1, 2 * normcdf(-abs(z)));
  h = p < alpha;
  result = [h; p; ci(:); z; estimates(:)];
  text = sprintf('h = %d\np = %.12g\nCI = %s\nz = %.12g\npHat = %s', ...
  h, p, ti92FormatValue(ci), z, ti92FormatValue(estimates));
end

function [successes, total] = ti92ProportionCounts(value, name)
  value = value(:);
  if numel(value) ~= 2 || ~all(isfinite(value)) || ~isreal(value) || ...
      any(value ~= fix(value)) || value(1) < 0 || value(2) <= 0 || value(1) > value(2)
    error('calculator:Ti:proportionCounts', '%s must contain [successes trials] with valid integer counts.', name);
  end
  successes = value(1);
  total = value(2);
end

function ci = ti92WilsonInterval(proportion, total, critical)
  scale = 1 + critical^2 / total;
  center = (proportion + critical^2 / (2 * total)) / scale;
  halfWidth = critical * sqrt(proportion * (1 - proportion) / total + ...
  critical^2 / (4 * total^2)) / scale;
  ci = center + [-1 1] * halfWidth;
end
%=============================================================================
