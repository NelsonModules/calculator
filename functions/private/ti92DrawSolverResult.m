%=============================================================================
function ti92DrawSolverResult(ax, state, result, operation)
  if any(strcmp(operation, {'Newton iterations', 'Secant iterations', ...
      'Bisection iterations', 'Fixed-point iterations'}))
    plot(ax, result(:, 1), result(:, 2), '-o', 'LineWidth', 1.5, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'Iteration');
    ylabel(ax, 'Estimate');
  elseif strcmp(operation, 'System Newton table')
    semilogy(ax, result(:, 1), max(result(:, 2), eps), '-o', ...
    'LineWidth', 1.5, 'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'Iteration');
    ylabel(ax, 'Residual norm');
  elseif any(strcmp(operation, {'Polynomial roots', 'Real polynomial roots'}))
    plot(ax, real(result), imag(result), 'o', 'MarkerSize', 8, ...
    'LineWidth', 1.5, 'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'Real');
    ylabel(ax, 'Imaginary');
    axis(ax, 'equal');
  elseif any(strcmp(operation, {'System Jacobian'}))
    imagesc(ax, abs(result));
    colorbar(ax);
    xlabel(ax, 'Variable');
    ylabel(ax, 'Equation');
  elseif any(strcmp(operation, {'Numeric system', 'System residual'}))
    bar(ax, 1:numel(result), result(:), 'FaceColor', [0.08 0.28 0.18]);
    xlabel(ax, 'Component');
    ylabel(ax, 'Value');
  elseif strcmp(operation, 'Jacobian condition')
    bar(ax, 1, result, 'FaceColor', [0.08 0.28 0.18]);
    xlim(ax, [0 2]);
    ylabel(ax, 'Condition number');
  elseif strcmp(operation, 'Verify candidate')
    bar(ax, 1, abs(result.residual), 'FaceColor', [0.08 0.28 0.18]);
    xlim(ax, [0 2]);
    ylabel(ax, 'Absolute residual');
  elseif any(strcmp(operation, {'Exact system', 'Exact scalar equation', ...
      'Solve inequality', 'Root multiplicity'}))
    error('calculator:Ti:solverPlotSolverResultCannotPlotted', 'This Solver result cannot be plotted.');
  else
    ti92DrawSolverFunction(ax, state, result, operation);
  end
  grid(ax, 'on');
end

function ti92DrawSolverFunction(ax, state, result, operation)
  controls = state.controls;
  variable = ti92SolverPlotVariable(controls.solverVariables.Value);
  expression = ti92SolverPlotExpression(controls.solverExpression.Value, operation);
  minimum = controls.solverMin.Value;
  maximum = controls.solverMax.Value;
  if maximum <= minimum
    guesses = ti92SolverGuessValues(controls.solverGuess.Value);
    center = guesses(1);
    minimum = center - 5;
    maximum = center + 5;
  end
  xValues = linspace(minimum, maximum, 600);
  yValues = zeros(size(xValues));
  for k = 1:numel(xValues)
    yValues(k) = ti92SolverScalarValue(xValues(k), expression, variable);
  end
  plot(ax, xValues, yValues, 'LineWidth', 1.5, 'Color', [0.08 0.28 0.18]);
  hold(ax, 'on');
  points = ti92SolverPlotPoints(result, operation);
  if ~isempty(points)
    values = zeros(size(points));
    for k = 1:numel(points)
      values(k) = ti92SolverScalarValue(points(k), expression, variable);
    end
    plot(ax, points, values, 'o', 'MarkerSize', 7, 'LineWidth', 1.4, ...
    'Color', [0.70 0.15 0.10]);
  end
  hold(ax, 'off');
  xlabel(ax, variable);
  ylabel(ax, 'Residual');
end

function variable = ti92SolverPlotVariable(text)
  names = strsplit(char(text), ',');
  variable = strtrim(names{1});
  if numel(names) ~= 1 || ~isvarname(variable)
    error('calculator:Ti:solverPlotFunctionPlotsRequireOne', 'Function plots require one valid variable name.');
  end
end

function expression = ti92SolverPlotExpression(text, operation)
  expression = char(text);
  if strcmp(operation, 'Intersection')
    parts = strsplit(expression, ';');
    if numel(parts) ~= 2
      error('calculator:Ti:solverPlotIntersectionRequiresTwoExpressions', 'Intersection requires two expressions separated by a semicolon.');
    end
    expression = ['(', strtrim(parts{1}), ')-(', strtrim(parts{2}), ')'];
  end
end

function points = ti92SolverPlotPoints(result, operation)
  if any(strcmp(operation, {'Root near guess', 'Root in interval', ...
      'All roots in range', 'Intersection'}))
    points = result(:).';
  elseif any(strcmp(operation, {'Minimum in range', 'Maximum in range'}))
    points = result(1);
  elseif strcmp(operation, 'Bracket scan')
    points = mean(result, 2).';
  else
    points = [];
  end
end
%=============================================================================
