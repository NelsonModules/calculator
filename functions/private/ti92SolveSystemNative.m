%=============================================================================
function [solution, table] = ti92SolveSystemNative(equations, names, initial, steps)
  steps = ti92SolverCount(steps, 1, 100, 'Newton steps');
  solution = initial(:);
  residual = ti92SystemResidual(solution, equations, names);
  if numel(residual) ~= numel(solution)
    error('calculator:Ti:solverSystemNumericSystemSolvingRequires', 'Numeric system solving requires one equation per variable.');
  end
  table = zeros(steps + 1, numel(solution) + 2);
  used = 0;
  for iteration = 0:steps
    residual = ti92SystemResidual(solution, equations, names);
    used = used + 1;
    table(used, :) = [iteration norm(residual) solution.'];
    if norm(residual, inf) <= 1e-12
      break
    elseif iteration == steps
      break
    end
    jacobian = ti92SystemJacobian(solution, equations, names);
    delta = -(jacobian \ residual);
    if any(~isfinite(delta))
      error('calculator:Ti:solverSystemSystemNewtonStepNot', 'System Newton step is not finite.');
    end
    solution = solution + delta;
  end
  table = table(1:used, :);
  if norm(ti92SystemResidual(solution, equations, names), inf) > 1e-8
    error('calculator:Ti:solverSystemSystemSolverDidNot', 'System solver did not converge within the selected steps.');
  end
end
%=============================================================================
