%=============================================================================
function [ok, text, result] = ti92EvaluateSolverControls(state)
  controls = state.controls;
  try
    if strcmp(controls.solverParameter.Enable, 'on')
      parameter = eval(char(controls.solverParameter.Value));
      if ~isnumeric(parameter) || ~isscalar(parameter) || ~isfinite(parameter)
        error('calculator:Ti:solverParameterSolverParameterOneFinite', 'Solver parameter must be one finite numeric scalar.');
      end
    else
      parameter = 20;
    end
    [ok, text, result] = ti92SolverCalculate(controls.solverExpression.Value, ...
    controls.solverVariables.Value, controls.solverGuess.Value, ...
    controls.solverMin.Value, controls.solverMax.Value, ...
    controls.solverOperation.Value, parameter);
  catch e
    ok = false;
    text = e.message;
    result = [];
  end
end
%=============================================================================
