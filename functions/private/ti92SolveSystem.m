%=============================================================================
function [ok, text, solution] = ti92SolveSystem(equations, variables, guesses)
  solution = [];
  try
    names = ti92SolverVariableNames(variables);
    initial = ti92SolverGuessValues(guesses);
    [solution, table] = ti92SolveSystemNative(equations, names, initial, 50);
    parts = cell(1, numel(names));
    for k = 1:numel(names)
      parts{k} = [names{k}, ' = ', sprintf('%.14f', solution(k))];
    end
    text = [strjoin(parts, sprintf('\n')), sprintf('\n'), ...
    'residual norm = ', num2str(table(end, 2), 6)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
