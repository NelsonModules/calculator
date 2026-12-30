%=============================================================================
function value = ti92RSquared(observed, fitted)
  total = sum((observed - mean(observed)).^2);
  if total == 0
    value = NaN;
  else
    value = 1 - sum((observed - fitted).^2) / total;
  end
end
%=============================================================================
