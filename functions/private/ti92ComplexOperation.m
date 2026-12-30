%=============================================================================
function result = ti92ComplexOperation(value, operation, parameter, angleMode)
  if ~isnumeric(value) || isempty(value) || any(~isfinite(value(:)))
    error('calculator:Ti:complexInput', 'A must contain finite numeric values.');
  end
  if strcmp(operation, 'Complex magnitude')
    result = abs(value);
  elseif strcmp(operation, 'Complex phase')
    result = ti92AngleFromRadians(angle(value), angleMode);
  elseif strcmp(operation, 'Complex conjugate')
    result = conj(value);
  elseif strcmp(operation, 'Complex real part')
    result = real(value);
  elseif strcmp(operation, 'Complex imaginary part')
    result = imag(value);
  elseif strcmp(operation, 'Complex to polar')
    ti92RequireComplexScalar(value, operation);
    result = [abs(value) ti92AngleFromRadians(angle(value), angleMode)];
  elseif strcmp(operation, 'Complex from polar')
    if ~isreal(value) || ~isvector(value) || numel(value) ~= 2 || value(1) < 0
      error('calculator:Ti:complexPolar', 'Complex from polar requires A = [nonnegativeRadius angle].');
    end
    radians = ti92AngleToRadians(value(2), angleMode);
    result = value(1) * (cos(radians) + 1i * sin(radians));
  elseif strcmp(operation, 'Complex roots')
    ti92RequireComplexScalar(value, operation);
    if ~isscalar(parameter) || ~isfinite(parameter) || parameter ~= fix(parameter) || ...
        parameter < 2 || parameter > 64
      error('calculator:Ti:complexRootOrder', 'Complex root order must be an integer from 2 through 64.');
    end
    indices = 0:parameter - 1;
    radius = abs(value)^(1 / parameter);
    angles = (angle(value) + 2 * pi * indices) / parameter;
    result = radius * (cos(angles) + 1i * sin(angles));
  else
    error('calculator:Ti:complexOperation', 'Unknown complex operation: %s', operation);
  end
end

function ti92RequireComplexScalar(value, operation)
  if ~isscalar(value)
    error('calculator:Ti:complexScalar', '%s requires a scalar A.', operation);
  end
end
%=============================================================================
