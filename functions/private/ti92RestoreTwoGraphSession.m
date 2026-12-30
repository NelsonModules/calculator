%=============================================================================
function state = ti92RestoreTwoGraphSession(state, session)
  if ~isfield(session, 'twoGraph')
    return
  end
  values = session.twoGraph;
  if isfield(values, 'expression1')
    state.controls.twoGraphExpression1.Value = values.expression1;
  end
  if isfield(values, 'expression2')
    state.controls.twoGraphExpression2.Value = values.expression2;
  end
  state = ti92RestoreTwoGraphBounds(state, values, 1);
  state = ti92RestoreTwoGraphBounds(state, values, 2);
  if isfield(values, 'active') && any(values.active == [1 2])
    state = ti92UpdateTwoGraphSelection(state, values.active);
  end
end

function state = ti92RestoreTwoGraphBounds(state, values, index)
  field = ['bounds', num2str(index)];
  if ~isfield(values, field) || numel(values.(field)) ~= 4
    return
  end
  bounds = values.(field);
  suffix = num2str(index);
  names = {'XMin', 'XMax', 'YMin', 'YMax'};
  for k = 1:4
    state.controls.(['twoGraph', names{k}, suffix]).Value = bounds(k);
  end
end
%=============================================================================
