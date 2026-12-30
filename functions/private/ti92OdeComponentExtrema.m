%=============================================================================
function result = ti92OdeComponentExtrema(tValues, yValues, component)
  component = ti92OdeComponentIndex(component, size(yValues, 2));
  values = yValues(:, component);
  [minimum, minimumIndex] = min(values);
  [maximum, maximumIndex] = max(values);
  result = struct('component', component, 'minimum', minimum, ...
  'minimumTime', tValues(minimumIndex), 'maximum', maximum, ...
  'maximumTime', tValues(maximumIndex));
end
%=============================================================================
