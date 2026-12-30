%=============================================================================
function [result, xValues, label] = ti92TransformNumeric(a, b, operation, parameter)
  count = numel(a);
  xValues = 0:count - 1;
  label = lower(operation);
  if strcmp(operation, 'DFT')
    result = fft(a);
  elseif strcmp(operation, 'Inverse DFT')
    result = ti92RealIfClose(ifft(a));
  elseif any(strcmp(operation, {'Magnitude spectrum', 'Phase spectrum', ...
      'Power spectrum'}))
    [result, xValues] = ti92BasicSpectrum(a, operation);
  elseif any(strcmp(operation, {'One-sided spectrum', 'Windowed spectrum'}))
    sampleRate = ti92PositiveParameter(parameter, 'Sample rate');
    if strcmp(operation, 'Windowed spectrum')
      a = a .* ti92HannWindow(count);
    end
    [xValues, result] = ti92OneSidedSpectrum(a, sampleRate);
  elseif strcmp(operation, 'Convolution')
    result = conv(a, b);
    xValues = 0:numel(result) - 1;
  elseif strcmp(operation, 'Cross-correlation')
    result = conv(a, conj(fliplr(b)));
    xValues = -(numel(b) - 1):numel(a) - 1;
  elseif strcmp(operation, 'Autocorrelation')
    result = conv(a, conj(fliplr(a)));
    xValues = -(count - 1):count - 1;
  elseif strcmp(operation, 'Circular convolution')
    transformLength = ti92TransformLength(parameter, max(count, numel(b)));
    result = ti92CircularConvolution(a, b, transformLength);
    xValues = 0:transformLength - 1;
  elseif strcmp(operation, 'Circular shift')
    shift = ti92IntegerParameter(parameter, 'Shift');
    result = circshift(a, [0 shift]);
  elseif any(strcmp(operation, {'Moving average', 'RMS envelope'}))
    window = ti92WindowParameter(parameter, count);
    result = ti92MovingSignal(a, window, strcmp(operation, 'RMS envelope'));
  elseif strcmp(operation, 'Cumulative energy')
    result = cumsum(abs(a).^2);
  elseif strcmp(operation, 'Spectral summary')
    sampleRate = ti92PositiveParameter(parameter, 'Sample rate');
    result = ti92SpectralSummary(a, sampleRate);
    xValues = [];
  else
    error('calculator:Ti:transformOperation', 'Unknown transform operation.');
  end
end

function value = ti92PositiveParameter(value, name)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || value <= 0
    error('calculator:Ti:transformParameterSPositive', '%s must be positive.', name);
  end
end

function value = ti92IntegerParameter(value, name)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || value ~= fix(value)
    error('calculator:Ti:transformParameterSInteger', '%s must be an integer.', name);
  end
end

function value = ti92TransformLength(value, minimum)
  value = ti92IntegerParameter(value, 'Transform length');
  if value < minimum
    error('calculator:Ti:transformLength', 'Transform length must fit both signals.');
  end
end

function value = ti92WindowParameter(value, count)
  value = ti92IntegerParameter(value, 'Window length');
  if value < 1 || value > count
    error('calculator:Ti:transformWindow', 'Window length must be from 1 to the signal length.');
  end
end
%=============================================================================
