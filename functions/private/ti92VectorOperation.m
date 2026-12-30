%=============================================================================
function result = ti92VectorOperation(a, b, operation, parameter, angleMode)
  a = ti92NumericVector(a, 'A');
  if strcmp(operation, 'Norm A')
    result = norm(a);
  elseif strcmp(operation, 'Normalize A')
    result = ti92NormalizeVector(a, 'A');
  elseif strcmp(operation, 'Direction cosines')
    ti92RequireRealVector(a, 'A');
    result = ti92NormalizeVector(a, 'A');
  elseif strcmp(operation, 'Rotate 2D A')
    ti92RequireRealVector(a, 'A');
    if numel(a) ~= 2
      error('calculator:Ti:vectorSizeRotate2dRequiresTwo', 'Rotate 2D requires a two-element A.');
    end
    angle = ti92AngleToRadians(parameter, angleMode);
    rotation = [cos(angle) -sin(angle); sin(angle) cos(angle)];
    result = (rotation * a(:)).';
  else
    b = ti92NumericVector(b, 'B');
    if strcmp(operation, 'Cross A B') || strcmp(operation, 'Rotate 3D A around B')
      if numel(a) ~= 3 || numel(b) ~= 3
        error('calculator:Ti:vectorSizeOperationRequiresTwoThree', 'This operation requires two three-element vectors.');
      end
    elseif numel(a) ~= numel(b) && ~strcmp(operation, 'Outer product')
      error('calculator:Ti:vectorSizeBHaveSameNumber', 'A and B must have the same number of elements.');
    end
    if strcmp(operation, 'Dot A B')
      result = dot(a, b);
    elseif strcmp(operation, 'Cross A B')
      result = cross(a, b);
    elseif strcmp(operation, 'Angle A B')
      ti92RequireRealVector(a, 'A');
      ti92RequireRealVector(b, 'B');
      denominator = norm(a) * norm(b);
      if denominator == 0
        error('calculator:Ti:zeroVectorAngleUndefinedZeroVector', 'The angle is undefined for a zero vector.');
      end
      cosine = max(-1, min(1, dot(a, b) / denominator));
      result = ti92AngleFromRadians(acos(cosine), angleMode);
    elseif strcmp(operation, 'Project A on B') || strcmp(operation, 'Reject A from B')
      denominator = dot(b, b);
      if denominator == 0
        error('calculator:Ti:zeroVectorProjectionOntoZeroVector', 'Projection onto a zero vector is undefined.');
      end
      projection = (dot(b, a) / denominator) * b;
      if strcmp(operation, 'Project A on B')
        result = projection;
      else
        result = a - projection;
      end
    elseif strcmp(operation, 'Distance A B')
      result = norm(a - b);
    elseif strcmp(operation, 'Hadamard A B')
      result = a .* b;
    elseif strcmp(operation, 'Outer product')
      result = a(:) * b(:)';
    elseif strcmp(operation, 'Rotate 3D A around B')
      ti92RequireRealVector(a, 'A');
      ti92RequireRealVector(b, 'B');
      axis = ti92NormalizeVector(b, 'B');
      angle = ti92AngleToRadians(parameter, angleMode);
      result = a * cos(angle) + cross(axis, a) * sin(angle) + ...
      axis * dot(axis, a) * (1 - cos(angle));
    else
      error('calculator:Ti:vectorOperation', 'Unknown vector operation: %s', operation);
    end
  end
end

function value = ti92NumericVector(value, name)
  if ~isnumeric(value) || isempty(value) || ~isvector(value) || any(~isfinite(value))
    error('calculator:Ti:vectorInput', '%s must be a finite numeric vector.', name);
  end
  value = value(:).';
end

function ti92RequireRealVector(value, name)
  if ~isreal(value)
    error('calculator:Ti:realVector', '%s must be real for this operation.', name);
  end
end

function value = ti92NormalizeVector(value, name)
  magnitude = norm(value);
  if magnitude == 0
    error('calculator:Ti:zeroVectorSNotZeroVector', '%s must not be a zero vector.', name);
  end
  value = value / magnitude;
end
%=============================================================================
