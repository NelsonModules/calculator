%=============================================================================
function [controls, result] = ti92RestoreMatrixValues(controls, values)
  controls.matrixInput.Value = values.input;
  controls.matrixRightSide.Value = values.rightSide;
  if isfield(values, 'operation')
    controls.matrixOperation.Value = values.operation;
  else
    controls.matrixOperation.Value = 'Determinant';
  end
  controls = ti92ConfigureMatrixOperation(controls);
  if isfield(values, 'result')
    result = values.result;
  else
    result = [];
  end
end
%=============================================================================
