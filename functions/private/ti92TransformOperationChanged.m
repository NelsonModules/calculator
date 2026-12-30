%=============================================================================
function ti92TransformOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureTransformOperation(state.controls);
  operation = char(source.Value);
  symbolic = any(strcmp(operation, {'Laplace transform', 'Inverse Laplace', ...
  'Fourier transform', 'Inverse Fourier'}));
  if symbolic && startsWith(char(state.controls.transformB.Value), '[')
    if strcmp(operation, 'Inverse Laplace')
      state.controls.transformB.Value = 's';
    elseif strcmp(operation, 'Inverse Fourier')
      state.controls.transformB.Value = 'w';
    else
      state.controls.transformB.Value = 't';
    end
  elseif ~symbolic && isempty(strfind(char(state.controls.transformB.Value), '['))
    state.controls.transformB.Value = '[1 1]';
  end
  fig.UserData = state;
end
%=============================================================================
