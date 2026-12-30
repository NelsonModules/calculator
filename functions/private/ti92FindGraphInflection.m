%=============================================================================
function point = ti92FindGraphInflection(fn, xmin, xmax)
  span = xmax - xmin;
  step = max(span * 1e-4, eps^(1 / 4) * max(1, abs((xmin + xmax) / 2)));
  secondDerivative = @(x) (fn(x + step) - 2 * fn(x) + fn(x - step)) / step^2;
  location = ti92FindGraphRoot(secondDerivative, xmin, xmax, (xmin + xmax) / 2);
  sideStep = max(span * 1e-3, 10 * step);
  left = secondDerivative(max(xmin, location - sideStep));
  right = secondDerivative(min(xmax, location + sideStep));
  if ~isfinite(left) || ~isfinite(right) || left * right >= 0
    error('calculator:Ti:noInflection', 'No curvature sign change was found in the current window.');
  end
  point = [location fn(location)];
end
%=============================================================================
