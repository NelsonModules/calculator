%=============================================================================
function ti92PlotGraphSeries(ax, x, y, style)
  if strcmp(style, 'Thick')
    plot(ax, x, y, '-', 'LineWidth', 2.5);
  elseif strcmp(style, 'Dashed')
    plot(ax, x, y, '--', 'LineWidth', 1.5);
  elseif strcmp(style, 'Dotted')
    plot(ax, x, y, ':', 'LineWidth', 1.5);
  elseif strcmp(style, 'Points')
    plot(ax, x, y, '.', 'MarkerSize', 7);
  elseif strcmp(style, 'Both')
    step = max(1, round(numel(x) / 20));
    lineHandle = plot(ax, x, y, '-', 'LineWidth', 1.4);
    markerIndices = 1:step:numel(x);
    plot(ax, x(markerIndices), y(markerIndices), 'o', 'LineStyle', 'none', ...
    'MarkerSize', 4, 'Color', lineHandle.Color, 'HandleVisibility', 'off');
  elseif strcmp(style, 'Square')
    step = max(1, round(numel(x) / 45));
    plot(ax, x(1:step:end), y(1:step:end), 's', 'LineStyle', 'none', ...
    'MarkerSize', 4);
  elseif strcmp(style, 'Animate')
    plot(ax, x, y, '-', 'LineWidth', 1.5);
  elseif strcmp(style, 'Path')
    lineHandle = plot(ax, x, y, '-', 'LineWidth', 1.5);
    step = max(1, round(numel(x) / 30));
    plot(ax, x(1:step:end), y(1:step:end), '.', 'LineStyle', 'none', ...
    'MarkerSize', 5, 'Color', lineHandle.Color, 'HandleVisibility', 'off');
  elseif strcmp(style, 'Above') || strcmp(style, 'Below')
    limit = ax.YLim(2);
    if strcmp(style, 'Below')
      limit = ax.YLim(1);
    end
    fill(ax, [x fliplr(x)], [y repmat(limit, size(y))], [0.45 0.52 0.48], ...
    'FaceAlpha', 0.18, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    plot(ax, x, y, '-', 'LineWidth', 1.5);
  else
    plot(ax, x, y, '-', 'LineWidth', 1.5);
  end
end
%=============================================================================
