%=============================================================================
function controls = ti92ConfigureMatrixOperation(controls)
  operation = char(controls.matrixOperation.Value);
  if any(strcmp(operation, {'Solve A\B', 'Least squares'}))
    controls.matrixBLabel.Text = 'Right side B';
    controls.matrixRightSide.Enable = 'on';
  elseif any(strcmp(operation, {'Kronecker product', 'Horizontal concatenate', ...
      'Vertical concatenate'}))
    controls.matrixBLabel.Text = 'Matrix B';
    controls.matrixRightSide.Enable = 'on';
  elseif strcmp(operation, 'Integer power')
    controls.matrixBLabel.Text = 'Exponent';
    controls.matrixRightSide.Enable = 'on';
  else
    controls.matrixBLabel.Text = 'Parameter B';
    controls.matrixRightSide.Enable = 'off';
  end
end
%=============================================================================
