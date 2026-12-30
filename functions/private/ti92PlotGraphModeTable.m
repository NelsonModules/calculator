%=============================================================================
function ti92PlotGraphModeTable(ax, values, mode)
  if strcmp(mode, 'Parametric')
    plot(ax, values(:, 2), values(:, 3), 'LineWidth', 1.6, 'Marker', '.');
    xlabel(ax, 'x');
    ylabel(ax, 'y');
  elseif strcmp(mode, 'Polar')
    plot(ax, values(:, 3), values(:, 4), 'LineWidth', 1.6, 'Marker', '.');
    xlabel(ax, 'x');
    ylabel(ax, 'y');
    axis(ax, 'equal');
  elseif strcmp(mode, '3D')
    scatter3(ax, values(:, 1), values(:, 2), values(:, 3), 14, values(:, 3), 'filled');
    xlabel(ax, 'x');
    ylabel(ax, 'y');
    zlabel(ax, 'z');
  else
    plot(ax, values(:, 1), values(:, 2:end), 'LineWidth', 1.6, 'Marker', '.');
  end
end
%=============================================================================
