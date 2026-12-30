%=============================================================================
function ti92OdeAnalysisOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureOdeAnalysisOperation(state.controls);
  operation = char(source.Value);
  if any(strcmp(operation, {'Equilibrium scan', 'Equilibrium stability'}))
    state.controls.odeAnalysisParameter.Value = '[-5 5]';
  elseif any(strcmp(operation, {'Jacobian at state', 'Linearized eigenvalues'}))
    state.controls.odeAnalysisParameter.Value = state.controls.odeAnalysisInitial.Value;
  elseif strcmp(operation, 'First target crossing')
    state.controls.odeAnalysisParameter.Value = '[1 0]';
  elseif strcmp(operation, 'Direction field')
    state.controls.odeAnalysisParameter.Value = '15';
  elseif ~isempty(state.controls.odeAnalysisParameterLabel.Text)
    state.controls.odeAnalysisParameter.Value = '1';
  end
  fig.UserData = state;
end
%=============================================================================
