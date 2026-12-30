%=============================================================================
function [renderer, ax] = ti92CreatePlotRenderer(sizePixels)
  renderer = figure('Visible', 'off', 'Position', [40 40 sizePixels], ...
  'MenuBar', 'none', 'NumberTitle', 'off', 'Color', [1 1 1]);
  ax = axes('Parent', renderer, 'Position', [0.09 0.12 0.86 0.80]);
end
%=============================================================================
