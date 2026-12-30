%=============================================================================
function ti92DrawOdeAnalysis(ax, state, operation, result, tValues, yValues)
  if strcmp(operation, 'Phase portrait')
    plot(ax, result(:, 1), result(:, 2), 'LineWidth', 1.6, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 'y1');
    ylabel(ax, 'y2');
    axis(ax, 'equal');
  elseif strcmp(operation, 'Norm trajectory')
    plot(ax, result(:, 1), result(:, 2), 'LineWidth', 1.6, ...
    'Color', [0.08 0.28 0.18]);
    xlabel(ax, 't');
    ylabel(ax, 'norm(y)');
  elseif strcmp(operation, 'Direction field')
    quiver(ax, result(:, 1), result(:, 2), result(:, 3), result(:, 4), ...
    0.45, 'Color', [0.55 0.62 0.48]);
    hold(ax, 'on');
    plot(ax, tValues, yValues, 'LineWidth', 1.8, 'Color', [0.08 0.28 0.18]);
    hold(ax, 'off');
    xlabel(ax, 't');
    ylabel(ax, 'y');
  elseif any(strcmp(operation, {'Equilibrium scan', 'Equilibrium stability'}))
    ti92DrawOdeEquilibria(ax, state, result);
  else
    plot(ax, tValues, yValues, 'LineWidth', 1.6);
    xlabel(ax, 't');
    ylabel(ax, 'state');
  end
end

function ti92DrawOdeEquilibria(ax, state, result)
  range = eval(char(state.controls.odeAnalysisParameter.Value));
  values = linspace(range(1), range(2), 500);
  slopes = zeros(size(values));
  time = state.controls.odeAnalysisFirst.Value;
  expression = state.controls.odeAnalysisExpression.Value;
  for k = 1:numel(values)
    slopes(k) = ti92OdeEvaluateSlope(time, values(k), expression);
  end
  plot(ax, values, slopes, 'LineWidth', 1.5, 'Color', [0.08 0.28 0.18]);
  hold(ax, 'on');
  if isstruct(result)
    roots = result.equilibria;
  else
    roots = result;
  end
  plot(ax, roots, zeros(size(roots)), 'o', 'MarkerSize', 7, ...
  'Color', [0.70 0.15 0.10]);
  hold(ax, 'off');
  xlabel(ax, 'y');
  ylabel(ax, 'dy/dt');
end
%=============================================================================
