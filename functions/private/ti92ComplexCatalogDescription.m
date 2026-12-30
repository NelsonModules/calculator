%=============================================================================
function text = ti92ComplexCatalogDescription(value)
  value = lower(strtrim(char(value)));
  if startsWith(value, 'real(')
    text = 'Return the real part of a number or exact expression.';
  elseif startsWith(value, 'imag(')
    text = 'Return the imaginary part of a number or exact expression.';
  elseif startsWith(value, 'conj(')
    text = 'Return the complex conjugate of a number or exact expression.';
  elseif startsWith(value, 'angle(')
    text = 'Return the phase angle using the selected angle mode.';
  else
    text = '';
  end
end
%=============================================================================
