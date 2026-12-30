%=============================================================================
function text = ti92BitwiseCatalogDescription(value)
  text = '';
  lowerValue = lower(strtrim(value));
  if startsWith(lowerValue, 'not ')
    text = 'Flip every bit in a signed 32-bit integer.';
  elseif contains(lowerValue, ' and ')
    text = 'Compare two signed 32-bit integers with a bitwise AND.';
  elseif contains(lowerValue, ' xor ')
    text = 'Compare two signed 32-bit integers with a bitwise exclusive OR.';
  elseif contains(lowerValue, ' or ')
    text = 'Compare two signed 32-bit integers with a bitwise OR.';
  end
end
%=============================================================================
