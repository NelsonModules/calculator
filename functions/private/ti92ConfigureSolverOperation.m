%=============================================================================
function controls = ti92ConfigureSolverOperation(controls)
  operation = char(controls.solverOperation.Value);
  iterative = any(strcmp(operation, {'Newton iterations', 'Secant iterations', ...
  'Bisection iterations', 'Fixed-point iterations', 'Numeric system', ...
  'System Newton table'}));
  sampled = any(strcmp(operation, {'All roots in range', 'Bracket scan'}));
  if iterative
    controls.solverParameterLabel.Text = 'Steps';
    controls.solverParameter.Enable = 'on';
  elseif sampled
    controls.solverParameterLabel.Text = 'Points';
    controls.solverParameter.Enable = 'on';
  else
    controls.solverParameterLabel.Text = '';
    controls.solverParameter.Enable = 'off';
  end
end
%=============================================================================
