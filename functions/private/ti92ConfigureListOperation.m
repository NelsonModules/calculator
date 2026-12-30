%=============================================================================
function controls = ti92ConfigureListOperation(controls)
  operation = char(controls.listOperation.Value);
  controls.listB.Enable = ti92ListUsesB(operation);
  if strcmp(operation, 'Map expression')
    controls.listParameterLabel.Text = 'f(x)';
    controls.listParameter.Value = ti92ListDefault(controls.listParameter.Value, 'x.^2');
  elseif strcmp(operation, 'Filter expression')
    controls.listParameterLabel.Text = 'Condition';
    controls.listParameter.Value = ti92ListDefault(controls.listParameter.Value, 'x > 2');
  elseif strcmp(operation, 'Linear interpolation')
    controls.listParameterLabel.Text = 'Query x';
  elseif any(strcmp(operation, {'Rotate', 'Shift with zeros'}))
    controls.listParameterLabel.Text = 'Positions';
  elseif any(strcmp(operation, {'Moving mean', 'Moving median'}))
    controls.listParameterLabel.Text = 'Window';
  else
    controls.listParameterLabel.Text = 'Parameter';
  end
  if ti92ListUsesParameter(operation)
    controls.listParameter.Enable = 'on';
  else
    controls.listParameter.Enable = 'off';
  end
end

function value = ti92ListDefault(value, fallback)
  value = char(value);
  if isempty(strtrim(value)) || strcmp(value, '2')
    value = fallback;
  end
end

function value = ti92ListUsesB(operation)
  value = any(strcmp(operation, {'Dot product', 'Cross product', 'Correlation', ...
  'Linear interpolation', 'Augment', 'Union', 'Intersection', 'A without B'}));
  if value
    value = 'on';
  else
    value = 'off';
  end
end

function value = ti92ListUsesParameter(operation)
  value = any(strcmp(operation, {'Rotate', 'Shift with zeros', ...
  'Linear interpolation', 'Map expression', 'Filter expression', ...
  'Moving mean', 'Moving median'}));
end
%=============================================================================
