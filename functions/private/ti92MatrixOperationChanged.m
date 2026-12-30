%=============================================================================
function ti92MatrixOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureMatrixOperation(state.controls);
  operation = char(source.Value);
  if strcmp(operation, 'Integer power')
    state.controls.matrixRightSide.Value = '2';
  elseif any(strcmp(operation, {'Kronecker product', 'Horizontal concatenate', ...
      'Vertical concatenate'}))
    state.controls.matrixRightSide.Value = 'eye(3)';
  elseif any(strcmp(operation, {'Solve A\B', 'Least squares'}))
    state.controls.matrixRightSide.Value = '[1; 0; 0]';
  end
  fig.UserData = state;
end
%=============================================================================
