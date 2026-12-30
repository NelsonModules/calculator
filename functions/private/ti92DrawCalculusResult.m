%=============================================================================
function ti92DrawCalculusResult(ax, state, result, operation)
  if any(strcmp(operation, {'Function table', 'Derivative table'}))
    plot(ax, result(:, 1), result(:, 2), 'LineWidth', 1.6, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'x');
    ylabel(ax, 'value');
  elseif strcmp(operation, 'Cumulative integral')
    plot(ax, result(:, 1), result(:, 3), 'LineWidth', 1.6, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'x');
    ylabel(ax, 'integral');
  elseif strcmp(operation, 'Fourier coefficients')
    plot(ax, result(:, 1), result(:, 2), '-o', result(:, 1), result(:, 3), '-s');
    xlabel(ax, 'harmonic');
    ylabel(ax, 'coefficient');
    legend(ax, {'a', 'b'});
  elseif strcmp(operation, 'Newton iterations')
    plot(ax, result(:, 1), result(:, 2), '-o', 'LineWidth', 1.5, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'iteration');
    ylabel(ax, 'x');
  elseif strcmp(operation, 'Taylor coefficients')
    stem(ax, 0:numel(result) - 1, result, 'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'order');
    ylabel(ax, 'coefficient');
  else
    ti92DrawCalculusFunction(ax, state, result, operation);
  end
  grid(ax, 'on');
end

function ti92DrawCalculusFunction(ax, state, result, operation)
  controls = state.controls;
  lower = controls.calculusLower.Value;
  upper = controls.calculusUpper.Value;
  if upper <= lower
    lower = controls.calculusPoint.Value - 5;
    upper = controls.calculusPoint.Value + 5;
  end
  xValues = linspace(lower, upper, 600);
  yValues = ti92CalculusValue(xValues, controls.calculusExpression.Value, ...
  controls.calculusVariable.Value);
  plot(ax, xValues, yValues, 'LineWidth', 1.5, 'Color', [0.08 0.28 0.18]);
  hold(ax, 'on');
  if any(strcmp(operation, {'All roots in range', 'Stationary points', ...
      'Inflection points'})) && ~isempty(result)
    points = result(:).';
    values = ti92CalculusValue(points, controls.calculusExpression.Value, ...
    controls.calculusVariable.Value);
    plot(ax, points, values, 'o', 'MarkerSize', 7, 'Color', [0.70 0.15 0.10]);
  elseif strcmp(operation, 'Tangent line')
    tangent = result(1) * xValues + result(2);
    plot(ax, xValues, tangent, '--', 'LineWidth', 1.4, 'Color', [0.70 0.15 0.10]);
  end
  hold(ax, 'off');
  xlabel(ax, controls.calculusVariable.Value);
  ylabel(ax, 'f');
end
%=============================================================================
