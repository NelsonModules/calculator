%=============================================================================
function value = ti92ConicVector(inputValue, count, name)
  if isnumeric(inputValue)
    value = inputValue;
  else
    value = evalin('base', char(inputValue));
  end
  if ~isnumeric(value) || ~isreal(value) || ~isvector(value) || ...
    numel(value) ~= count || any(~isfinite(value))
    error('calculator:Ti:conicInput', '%s must contain %s finite real values.', name, int2str(count));
  end
  value = double(value(:).');
end
%=============================================================================
