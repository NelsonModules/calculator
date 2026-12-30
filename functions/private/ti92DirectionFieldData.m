%=============================================================================
function [ok, text, tGrid, yGrid, tDirection, yDirection] = ...
  ti92DirectionFieldData(expression, tLimits, yLimits, density)
  tGrid = [];
  yGrid = [];
  tDirection = [];
  yDirection = [];
  try
    density = round(density);
    if numel(tLimits) ~= 2 || numel(yLimits) ~= 2 || density < 3 || density > 40
      error('calculator:Ti:directionFieldInvalidDirectionFieldLimits', 'Invalid direction-field limits or density.');
    end
    [tGrid, yGrid] = meshgrid(linspace(tLimits(1), tLimits(2), density), ...
    linspace(yLimits(1), yLimits(2), density));
    slopes = zeros(size(tGrid));
    for k = 1:numel(tGrid)
      t = tGrid(k);
      y = yGrid(k);
      slopes(k) = eval(char(expression));
    end
    if any(~isfinite(slopes(:))) || ~isreal(slopes)
      error('calculator:Ti:directionFieldDirectionFieldSlopesFinite', 'Direction-field slopes must be finite real values.');
    end
    magnitude = sqrt(1 + slopes .^ 2);
    tDirection = 1 ./ magnitude;
    yDirection = slopes ./ magnitude;
    text = ['Direction field: ', num2str(density), ' by ', num2str(density), '.'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
