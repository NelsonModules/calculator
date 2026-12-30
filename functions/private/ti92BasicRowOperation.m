%=============================================================================
function output = ti92BasicRowOperation(operation, varargin)
  if strcmp(operation, 'mrow')
    ti92RowCount(operation, varargin, 3);
    scale = ti92RowScale(varargin{1});
    output = ti92RowMatrix(varargin{2});
    row = ti92RowIndex(varargin{3}, size(output, 1));
    output(row, :) = scale * output(row, :);
  elseif strcmp(operation, 'mrowadd')
    ti92RowCount(operation, varargin, 4);
    scale = ti92RowScale(varargin{1});
    output = ti92RowMatrix(varargin{2});
    source = ti92RowIndex(varargin{3}, size(output, 1));
    target = ti92RowIndex(varargin{4}, size(output, 1));
    output(target, :) = scale * output(source, :) + output(target, :);
  else
    ti92RowCount(operation, varargin, 3);
    output = ti92RowMatrix(varargin{1});
    source = ti92RowIndex(varargin{2}, size(output, 1));
    target = ti92RowIndex(varargin{3}, size(output, 1));
    if strcmp(operation, 'rowadd')
      output(target, :) = output(source, :) + output(target, :);
    else
      temporary = output(source, :);
      output(source, :) = output(target, :);
      output(target, :) = temporary;
    end
  end
end

function matrix = ti92RowMatrix(value)
  matrix = ti92BasicMatrixValue(value, 'matrix');
  if isvector(matrix)
    error('calculator:Ti:matrixValueMatrixMultipleRowsRequired', 'A matrix with multiple rows is required.');
  end
end

function value = ti92RowScale(value)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
    error('calculator:Ti:matrixValueRowMultiplierFiniteScalar', 'Row multiplier must be a finite scalar.');
  end
end

function index = ti92RowIndex(value, count)
  index = ti92BasicIntegerIndex(value, 'row index', 1);
  if index > count
    error('calculator:Ti:matrixIndexRowIndexOutsideMatrix', 'Row index is outside the matrix.');
  end
end

function ti92RowCount(operation, values, expected)
  if numel(values) ~= expected
    error('calculator:Ti:matrixArgumentsSReceivedInvalidArgument', '%s received an invalid argument count.', operation);
  end
end
%=============================================================================
