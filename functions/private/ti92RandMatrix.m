%=============================================================================
function value = ti92RandMatrix(rows, columns)
  rows = double(rows);
  columns = double(columns);
  if ~isscalar(rows) || ~isscalar(columns) || any(~isfinite([rows columns])) || ...
      rows < 0 || columns < 0 || rows ~= fix(rows) || columns ~= fix(columns)
    error('calculator:Ti:matrixSize', 'Matrix dimensions must be nonnegative integers.');
  end
  value = floor(19 * rand(rows, columns)) - 9;
end
%=============================================================================
