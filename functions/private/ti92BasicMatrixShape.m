%=============================================================================
function output = ti92BasicMatrixShape(operation, varargin)
  switch operation
    case {'augment', 'augmentrows'}
      output = ti92Augment(operation, varargin{:});
    case 'list4mat'
      output = ti92ListToMatrix(varargin{:});
    case 'mat4list'
      ti92CountArguments(operation, varargin, 1, 1);
      matrix = ti92BasicMatrixValue(varargin{1}, 'matrix');
      output = reshape(matrix.', 1, []);
    case 'newmat'
      ti92CountArguments(operation, varargin, 2, 2);
      rows = ti92BasicIntegerIndex(varargin{1}, 'rows', 0);
      columns = ti92BasicIntegerIndex(varargin{2}, 'columns', 0);
      output = zeros(rows, columns);
    case {'coldim', 'rowdim'}
      ti92CountArguments(operation, varargin, 1, 1);
      matrix = ti92BasicMatrixValue(varargin{1}, 'matrix');
      dimension = 2 - strcmp(operation, 'rowdim');
      output = size(matrix, dimension);
    case {'colnorm', 'rownorm', 'norm'}
      output = ti92MatrixNorm(operation, varargin{:});
    case 'submat'
      output = ti92SubMatrix(varargin{:});
  end
end

function output = ti92Augment(operation, varargin)
  ti92CountArguments(operation, varargin, 2, 2);
  first = ti92BasicMatrixValue(varargin{1}, 'first value');
  second = ti92BasicMatrixValue(varargin{2}, 'second value');
  if strcmp(operation, 'augmentrows')
    if size(first, 2) ~= size(second, 2)
      error('calculator:Ti:matrixDimensionMatricesHaveEqualColumn', 'Matrices must have equal column counts.');
    end
    output = [first; second];
  elseif isrow(first) && isrow(second)
    output = [first second];
  elseif size(first, 1) == size(second, 1)
    output = [first second];
  else
    error('calculator:Ti:matrixDimensionMatricesHaveEqualRow', 'Matrices must have equal row counts.');
  end
end

function output = ti92ListToMatrix(varargin)
  ti92CountArguments('list4mat', varargin, 1, 2);
  list = ti92BasicMatrixValue(varargin{1}, 'list');
  if ~isvector(list) && ~isempty(list)
    error('calculator:Ti:matrixValueList4matRequiresList', 'list4mat requires a list.');
  end
  columns = numel(list);
  if numel(varargin) == 2
    columns = ti92BasicIntegerIndex(varargin{2}, 'elementsPerRow', 1);
  end
  if isempty(list)
    output = zeros(0, columns);
    return
  end
  rows = ceil(numel(list) / columns);
  padded = [reshape(list, 1, []) zeros(1, rows * columns - numel(list))];
  output = reshape(padded, columns, rows).';
end

function output = ti92MatrixNorm(operation, varargin)
  ti92CountArguments(operation, varargin, 1, 1);
  matrix = ti92BasicMatrixValue(varargin{1}, 'matrix');
  if strcmp(operation, 'colnorm')
    output = max(sum(abs(matrix), 1));
  elseif strcmp(operation, 'rownorm')
    output = max(sum(abs(matrix), 2));
  else
    output = sqrt(sum(abs(matrix(:)) .^ 2));
  end
end

function output = ti92SubMatrix(varargin)
  ti92CountArguments('submat', varargin, 1, 5);
  matrix = ti92BasicMatrixValue(varargin{1}, 'matrix');
  bounds = [1 1 size(matrix, 1) size(matrix, 2)];
  names = {'startRow', 'startColumn', 'endRow', 'endColumn'};
  for k = 2:numel(varargin)
    bounds(k - 1) = ti92BasicIntegerIndex(varargin{k}, names{k - 1}, 1);
  end
  if bounds(3) < bounds(1) || bounds(4) < bounds(2) || ...
      bounds(3) > size(matrix, 1) || bounds(4) > size(matrix, 2)
    error('calculator:Ti:matrixIndexSubmatrixBoundsOutsideMatrix', 'Submatrix bounds are outside the matrix.');
  end
  output = matrix(bounds(1):bounds(3), bounds(2):bounds(4));
end

function ti92CountArguments(operation, values, minimum, maximum)
  if numel(values) < minimum || numel(values) > maximum
    error('calculator:Ti:matrixArgumentsSReceivedInvalidArgument', '%s received an invalid argument count.', operation);
  end
end
%=============================================================================
