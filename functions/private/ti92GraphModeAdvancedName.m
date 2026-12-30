%=============================================================================
function mode = ti92GraphModeAdvancedName(graphMode)
  mode = '';
  if any(strcmp(graphMode, {'Parametric', 'Polar'}))
    mode = graphMode;
  elseif strcmp(graphMode, 'Differential Eq.')
    mode = 'ODE';
  end
end
%=============================================================================
