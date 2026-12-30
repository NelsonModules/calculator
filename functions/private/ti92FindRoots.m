%=============================================================================
function [ok, text, rootsFound] = ti92FindRoots(expression, xmin, xmax)
  rootsFound = [];
  try
    if ~isscalar(xmin) || ~isscalar(xmax) || xmin >= xmax
      error('calculator:Ti:rootRange', 'Root range must satisfy xmin < xmax.');
    end
    x = linspace(xmin, xmax, 1201);
    y = ti92RootValues(x, expression);
    if isscalar(y)
      y = repmat(y, size(x));
    end
    if numel(y) ~= numel(x) || ~isreal(y)
      error('calculator:Ti:rootValues', 'Equation must return real values over the range.');
    end
    for k = 1:numel(x) - 1
      if ~isfinite(y(k)) || ~isfinite(y(k + 1))
        continue
      end
      candidate = [];
      if y(k) == 0
        candidate = x(k);
      elseif y(k) * y(k + 1) < 0
        candidate = fzero(@(v) ti92RootValues(v, expression), [x(k) x(k + 1)]);
      end
      rootsFound = ti92AppendUniqueRoot(rootsFound, candidate, xmax - xmin);
    end
    if isfinite(y(end)) && y(end) == 0
      rootsFound = ti92AppendUniqueRoot(rootsFound, x(end), xmax - xmin);
    end
    text = ['roots = ', mat2str(rootsFound, 12)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function value = ti92RootValues(x, expression)
  value = eval(char(expression));
end

function rootsFound = ti92AppendUniqueRoot(rootsFound, candidate, span)
  if isempty(candidate) || ~isfinite(candidate)
    return
  end
  tolerance = max(1e-9, span * 1e-8);
  if isempty(rootsFound) || all(abs(rootsFound - candidate) > tolerance)
    rootsFound(end + 1) = candidate;
  end
end
%=============================================================================
