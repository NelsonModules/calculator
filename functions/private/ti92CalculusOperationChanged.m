%=============================================================================
function ti92CalculusOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureCalculusOperation(state.controls);
  operation = char(source.Value);
  if strcmp(operation, 'Taylor value')
    state.controls.calculusParameter.Value = '[6 1.5]';
  elseif any(strcmp(operation, {'All roots in range', 'Stationary points', ...
      'Inflection points', 'Function table', 'Derivative table', ...
      'Cumulative integral'}))
    state.controls.calculusParameter.Value = '101';
  elseif ~isempty(state.controls.calculusParameterLabel.Text)
    state.controls.calculusParameter.Value = '6';
  end
  fig.UserData = state;
end
%=============================================================================
