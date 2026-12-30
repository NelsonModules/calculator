%=============================================================================
function root = ti92FindGraphRoot(fn, xmin, xmax, guess)
  x = linspace(xmin, xmax, 2001);
  y = fn(x);
  if ~isnumeric(y) || ~isreal(y) || numel(y) ~= numel(x)
    error('calculator:Ti:graphSizeExpressionReturnOneReal', 'Expression must return one real value per x.');
  end
  y = reshape(y, size(x));
  finite = isfinite(y);
  crossings = find(finite(1:end - 1) & finite(2:end) & ...
  y(1:end - 1) .* y(2:end) <= 0);
  if ~isempty(crossings)
    centers = (x(crossings) + x(crossings + 1)) / 2;
    [unused, offset] = min(abs(centers - guess));
    index = crossings(offset);
    if y(index) == 0
      root = x(index);
    elseif y(index + 1) == 0
      root = x(index + 1);
    else
      root = fzero(fn, [x(index) x(index + 1)]);
    end
    return
  end
  candidates = find(finite);
  if isempty(candidates)
    error('calculator:Ti:noRootNoFiniteGraphValues', 'No finite graph values exist in the current window.');
  end
  [unused, offset] = min(abs(y(candidates)));
  index = candidates(offset);
  left = x(max(1, index - 1));
  right = x(min(numel(x), index + 1));
  if left == right
    root = x(index);
  else
    root = fminbnd(@(value) abs(fn(value)), left, right);
  end
  scale = max(1, max(abs(y(candidates))));
  if abs(fn(root)) > 1e-8 * scale
    error('calculator:Ti:noRootNoZeroFoundCurrent', 'No zero found in the current window.');
  end
end
%=============================================================================
