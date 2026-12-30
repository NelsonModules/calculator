%=============================================================================
function output = ti92BasicMatrixVector(operation, varargin)
  switch operation
    case 'dotp'
      ti92VectorCount(operation, varargin, 2, 2);
      first = ti92Vector(varargin{1}, 'first vector');
      second = ti92Vector(varargin{2}, 'second vector');
      if numel(first) ~= numel(second)
        error('calculator:Ti:matrixDimensionVectorsHaveEqualDimensions', 'Vectors must have equal dimensions.');
      end
      output = sum(first(:) .* second(:));
    case 'crossp'
      output = ti92CrossProduct(varargin{:});
    case 'unitv'
      ti92VectorCount(operation, varargin, 1, 1);
      vector = ti92Vector(varargin{1}, 'vector');
      magnitude = sqrt(sum(abs(vector(:)) .^ 2));
      if magnitude == 0
        error('calculator:Ti:matrixDomain', 'A zero vector has no unit vector.');
      end
      output = vector / magnitude;
    case 'polyeval'
      output = ti92PolynomialValue(varargin{:});
    case {'sum', 'product'}
      output = ti92ListAggregate(operation, varargin{:});
  end
end

function output = ti92CrossProduct(varargin)
  ti92VectorCount('crossP', varargin, 2, 2);
  first = ti92Vector(varargin{1}, 'first vector');
  second = ti92Vector(varargin{2}, 'second vector');
  if numel(first) ~= numel(second) || ~any(numel(first) == [2 3])
    error('calculator:Ti:matrixDimensionCrossProductVectorsHave', 'Cross product vectors must have dimension 2 or 3.');
  end
  columnResult = iscolumn(first) && iscolumn(second);
  first = [reshape(first, 1, []) zeros(1, 3 - numel(first))];
  second = [reshape(second, 1, []) zeros(1, 3 - numel(second))];
  output = [first(2) * second(3) - first(3) * second(2), ...
  first(3) * second(1) - first(1) * second(3), ...
  first(1) * second(2) - first(2) * second(1)];
  if columnResult
    output = output.';
  end
end

function output = ti92PolynomialValue(varargin)
  ti92VectorCount('polyEval', varargin, 2, 2);
  coefficients = ti92Vector(varargin{1}, 'coefficient list');
  points = ti92BasicMatrixValue(varargin{2}, 'evaluation value');
  output = zeros(size(points));
  for k = 1:numel(coefficients)
    output = output .* points + coefficients(k);
  end
end

function output = ti92ListAggregate(operation, varargin)
  ti92VectorCount(operation, varargin, 1, 3);
  list = ti92Vector(varargin{1}, 'list');
  first = 1;
  last = numel(list);
  if numel(varargin) >= 2
    first = ti92BasicIntegerIndex(varargin{2}, 'start', 1);
  end
  if numel(varargin) == 3
    last = ti92BasicIntegerIndex(varargin{3}, 'end', 1);
  end
  if first > last || last > numel(list)
    error('calculator:Ti:matrixIndexListRangeOutsideList', 'List range is outside the list.');
  end
  if strcmp(operation, 'sum')
    output = sum(list(first:last));
  else
    output = prod(list(first:last));
  end
end

function value = ti92Vector(value, name)
  value = ti92BasicMatrixValue(value, name);
  if ~isvector(value)
    error('calculator:Ti:matrixValueSVector', '%s must be a vector.', name);
  end
end

function ti92VectorCount(operation, values, minimum, maximum)
  if numel(values) < minimum || numel(values) > maximum
    error('calculator:Ti:matrixArgumentsSReceivedInvalidArgument', '%s received an invalid argument count.', operation);
  end
end
%=============================================================================
