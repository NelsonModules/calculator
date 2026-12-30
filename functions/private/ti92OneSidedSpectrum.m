%=============================================================================
function [frequencies, amplitude] = ti92OneSidedSpectrum(signal, sampleRate)
  count = numel(signal);
  transformed = fft(signal);
  last = floor(count / 2) + 1;
  amplitude = abs(transformed(1:last)) / count;
  if count > 2
    if rem(count, 2) == 0
      interior = 2:last - 1;
    else
      interior = 2:last;
    end
    amplitude(interior) = 2 * amplitude(interior);
  end
  frequencies = (0:last - 1) * sampleRate / count;
end
%=============================================================================
