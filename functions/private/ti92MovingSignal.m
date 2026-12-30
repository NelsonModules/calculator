%=============================================================================
function result = ti92MovingSignal(signal, window, rmsMode)
  if rmsMode
    source = abs(signal).^2;
  else
    source = signal;
  end
  fullResult = conv(source, ones(1, window) / window);
  first = floor(window / 2) + 1;
  result = fullResult(first:first + numel(signal) - 1);
  if rmsMode
    result = sqrt(max(0, real(result)));
  end
end
%=============================================================================
