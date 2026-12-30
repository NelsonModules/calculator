%=============================================================================
function result = ti92OdeDirectionFieldResult(expression, tValues, yValues, density)
  if size(yValues, 2) ~= 1
    error('calculator:Ti:odeAnalysisFieldDirectionFieldRequiresScalar', 'A direction field requires a scalar differential equation.');
  end
  if ~isscalar(density) || density ~= fix(density) || density < 3 || density > 40
    error('calculator:Ti:odeAnalysisFieldDirectionFieldGridSize', 'Direction-field grid size must be from 3 to 40.');
  end
  minimum = min(yValues);
  maximum = max(yValues);
  span = maximum - minimum;
  if span == 0
    span = max(1, abs(minimum));
  end
  limits = [minimum - 0.15 * span maximum + 0.15 * span];
  [ok, text, tGrid, yGrid, tDirection, yDirection] = ...
  ti92DirectionFieldData(expression, [tValues(1) tValues(end)], limits, density);
  if ~ok
    error('calculator:Ti:odeAnalysisField', text);
  end
  result = [tGrid(:) yGrid(:) tDirection(:) yDirection(:)];
end
%=============================================================================
