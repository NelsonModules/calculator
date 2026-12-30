%=============================================================================
function value = ti92NewList(count)
  count = double(count);
  if ~isscalar(count) || ~isfinite(count) || count < 0 || count ~= fix(count)
    error('calculator:Ti:listSizeListSizeNonnegativeInteger', 'List size must be a nonnegative integer.');
  end
  value = zeros(1, count);
end
%=============================================================================
