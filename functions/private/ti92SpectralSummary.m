%=============================================================================
function result = ti92SpectralSummary(signal, sampleRate)
  count = numel(signal);
  transformed = fft(signal);
  if isreal(signal)
    last = floor(count / 2) + 1;
    frequencies = (0:last - 1) * sampleRate / count;
    powerValues = abs(transformed(1:last)).^2 / count^2;
    if count > 2
      if rem(count, 2) == 0
        interior = 2:last - 1;
      else
        interior = 2:last;
      end
      powerValues(interior) = 2 * powerValues(interior);
    end
  else
    frequencies = (0:count - 1) * sampleRate / count;
    negative = frequencies > sampleRate / 2;
    frequencies(negative) = frequencies(negative) - sampleRate;
    powerValues = abs(transformed).^2 / count^2;
  end
  totalPower = sum(powerValues);
  if totalPower == 0
    centroid = 0;
    bandwidth = 0;
    dominant = 0;
  else
    centroid = sum(frequencies .* powerValues) / totalPower;
    bandwidth = sqrt(sum(((frequencies - centroid).^2) .* powerValues) / totalPower);
    [unused, index] = max(powerValues);
    dominant = frequencies(index);
  end
  result = struct('dominantFrequency', dominant, 'centroid', centroid, ...
  'bandwidth', bandwidth, 'totalPower', totalPower, ...
  'rms', sqrt(mean(abs(signal).^2)), 'peak', max(abs(signal)));
end
%=============================================================================
