%=============================================================================
function imageData = ti92RenderTwoGraphImage(expression, bounds, state, index)
  renderer = [];
  filename = '';
  try
    [renderer, ax] = ti92CreatePlotRenderer([288 120]);
    renderer.Color = [0.71 0.78 0.63];
    ax.Color = [0.71 0.78 0.63];
    ax.Position = [0.12 0.16 0.84 0.78];
    x = linspace(bounds(1), bounds(2), 480);
    y = ti92GraphSampleValues(expression, x);
    colors = {[0.05 0.12 0.06], [0.02 0.24 0.18]};
    plot(ax, x, y, 'LineWidth', 1.6, 'Color', colors{index});
    xlim(ax, bounds(1:2));
    ylim(ax, bounds(3:4));
    ti92ApplyGraphFormat(ax, state, false);
    filename = fullfile(ti92TempDirectory(), ...
    ['ti92_two_graph_', num2str(renderer.Number), '.png']);
    saveas(renderer, filename);
    imageData = double(imread(filename)) / 255;
    imageData = imresize(imageData, [120 288]);
    ti92CloseTwoGraphRenderer(renderer, filename);
  catch e
    ti92CloseTwoGraphRenderer(renderer, filename);
    rethrow(e);
  end
end

function ti92CloseTwoGraphRenderer(renderer, filename)
  if ~isempty(renderer) && isgraphics(renderer)
    delete(renderer);
  end
  if ~isempty(filename) && isfile(filename)
    delete(filename);
  end
end
%=============================================================================
