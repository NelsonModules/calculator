%=============================================================================
function controls = ti92ConfigureOdeAnalysisOperation(controls)
  operation = char(controls.odeAnalysisOperation.Value);
  label = ti92OdeAnalysisParameterLabel(operation);
  controls.odeAnalysisParameterLabel.Text = label;
  if isempty(label)
    controls.odeAnalysisParameter.Enable = 'off';
  else
    controls.odeAnalysisParameter.Enable = 'on';
  end
end

function label = ti92OdeAnalysisParameterLabel(operation)
  if strcmp(operation, 'State at time')
    label = 't';
  elseif any(strcmp(operation, {'Component extrema', 'Zero crossings'}))
    label = 'Comp';
  elseif strcmp(operation, 'First target crossing')
    label = '[c v]';
  elseif any(strcmp(operation, {'Equilibrium scan', 'Equilibrium stability'}))
    label = 'Range';
  elseif any(strcmp(operation, {'Jacobian at state', 'Linearized eigenvalues'}))
    label = 'State';
  elseif strcmp(operation, 'Direction field')
    label = 'Grid';
  else
    label = '';
  end
end
%=============================================================================
