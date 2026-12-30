%=============================================================================
function output = ti92BasicEchelon(operation, varargin)
  if isempty(varargin) || numel(varargin) > 2
    error('calculator:Ti:matrixArgumentsSRequiresMatrixOptional', '%s requires a matrix and optional tolerance.', operation);
  end
  output = double(ti92BasicMatrixValue(varargin{1}, 'matrix'));
  if isempty(output) || any(~isfinite(output(:)))
    error('calculator:Ti:matrixValueEchelonFormRequiresFinite', 'Echelon form requires a finite nonempty matrix.');
  end
  tolerance = 5e-14 * max(size(output)) * max(sum(abs(output), 2));
  if numel(varargin) == 2
    tolerance = varargin{2};
    if ~isnumeric(tolerance) || ~isscalar(tolerance) || ...
        ~isfinite(tolerance) || tolerance < 0
      error('calculator:Ti:matrixToleranceToleranceNonnegativeScalar', 'Tolerance must be a nonnegative scalar.');
    end
  end
  pivotRow = 1;
  for column = 1:size(output, 2)
    if pivotRow > size(output, 1)
      break
    end
    [magnitude, relative] = max(abs(output(pivotRow:end, column)));
    if magnitude <= tolerance
      continue
    end
    selected = pivotRow + relative - 1;
    if selected ~= pivotRow
      output([pivotRow selected], :) = output([selected pivotRow], :);
    end
    output(pivotRow, :) = output(pivotRow, :) / output(pivotRow, column);
    if strcmp(operation, 'rref')
      rows = [1:pivotRow - 1 pivotRow + 1:size(output, 1)];
    else
      rows = pivotRow + 1:size(output, 1);
    end
    for row = rows
      output(row, :) = output(row, :) - output(row, column) * output(pivotRow, :);
    end
    pivotRow = pivotRow + 1;
  end
  output(abs(output) <= tolerance) = 0;
end
%=============================================================================
