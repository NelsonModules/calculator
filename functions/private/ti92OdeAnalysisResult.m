%=============================================================================
function result = ti92OdeAnalysisResult(expression, initialText, first, last, ...
  steps, operation, parameter, tValues, yValues)
  if strcmp(operation, 'Trajectory')
    result = [tValues yValues];
  elseif strcmp(operation, 'Final state')
    result = yValues(end, :);
  elseif strcmp(operation, 'State at time')
    result = ti92OdeInterpolateState(tValues, yValues, parameter);
  elseif strcmp(operation, 'Component extrema')
    result = ti92OdeComponentExtrema(tValues, yValues, parameter);
  elseif any(strcmp(operation, {'Time integral', 'Time average'}))
    result = ti92OdeTimeIntegral(tValues, yValues);
    if strcmp(operation, 'Time average')
      result = result / (tValues(end) - tValues(1));
    end
  elseif strcmp(operation, 'Norm trajectory')
    result = [tValues sqrt(sum(abs(yValues).^2, 2))];
  elseif strcmp(operation, 'Phase portrait')
    if size(yValues, 2) < 2
      error('calculator:Ti:odeAnalysisPhase', 'A phase portrait requires at least two state variables.');
    end
    result = yValues(:, 1:2);
  elseif strcmp(operation, 'Zero crossings')
    result = ti92OdeCrossings(tValues, yValues, parameter, 0);
  elseif strcmp(operation, 'First target crossing')
    result = ti92OdeTargetCrossing(tValues, yValues, parameter);
  elseif any(strcmp(operation, {'Equilibrium scan', 'Equilibrium stability'}))
    roots = ti92OdeEquilibria(expression, first, parameter);
    if strcmp(operation, 'Equilibrium scan')
      result = roots;
    else
      result = ti92OdeEquilibriumStability(expression, first, roots);
    end
  elseif any(strcmp(operation, {'Jacobian at state', 'Linearized eigenvalues'}))
    jacobian = ti92OdeJacobian(expression, first, parameter);
    if strcmp(operation, 'Jacobian at state')
      result = jacobian;
    else
      result = eig(jacobian);
    end
  elseif any(strcmp(operation, {'Euler final error', 'RK4 final error', ...
      'Solver comparison'}))
    result = ti92OdeSolverErrors(expression, initialText, first, last, steps, operation);
  elseif strcmp(operation, 'Step statistics')
    result = ti92OdeStepStatistics(tValues);
  elseif strcmp(operation, 'Direction field')
    result = ti92OdeDirectionFieldResult(expression, tValues, yValues, parameter);
  elseif strcmp(operation, 'Energy drift')
    result = ti92OdeEnergyDrift(yValues);
  else
    error('calculator:Ti:odeAnalysisOperation', 'Unknown analysis operation.');
  end
end
%=============================================================================
