%=============================================================================
function value = ti92BasicDim(input)
  if isvector(input)
    value = numel(input);
  else
    value = size(input);
  end
end
%=============================================================================
