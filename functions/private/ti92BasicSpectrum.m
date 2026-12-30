%=============================================================================
function [result, bins] = ti92BasicSpectrum(signal, operation)
  transformed = fft(signal);
  bins = 0:numel(signal) - 1;
  if strcmp(operation, 'Magnitude spectrum')
    result = abs(transformed);
  elseif strcmp(operation, 'Phase spectrum')
    result = unwrap(angle(transformed));
  else
    result = abs(transformed).^2 / numel(signal);
  end
end
%=============================================================================
