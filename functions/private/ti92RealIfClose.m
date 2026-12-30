%=============================================================================
function value = ti92RealIfClose(value)
  tolerance = 100 * eps * max(1, max(abs(value(:))));
  if max(abs(imag(value(:)))) <= tolerance
    value = real(value);
  end
end
%=============================================================================
