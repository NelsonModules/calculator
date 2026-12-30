%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92GraphEnvironmentCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  raw = strtrim(char(expression));
  if startsWith(lower(raw), 'setgraph')
    [handled, state, ok, text, value] = ti92HandleSetGraph(state, raw);
    return
  end
  [name, assigned] = ti92ParseGraphSystemAssignment(raw);
  names = ti92GraphSystemNames();
  if isempty(name) && any(strcmpi(names, raw))
    handled = true;
    name = lower(raw);
    try
      value = ti92GraphSystemValue(state, name);
      text = num2str(value, 12);
      ok = true;
    catch e
      text = e.message;
    end
  elseif any(strcmp(names, name))
    handled = true;
    try
      value = ti92EvaluateGraphSystemExpression(state, assigned);
      state = ti92SetGraphSystemValue(state, name, value);
      text = num2str(value, 12);
      ok = true;
    catch e
      text = e.message;
    end
  end
end

function [handled, state, ok, text, value] = ti92HandleSetGraph(state, raw)
  handled = false;
  ok = false;
  text = '';
  value = [];
  prefix = 'setgraph';
  if length(raw) <= length(prefix) || ...
      (raw(length(prefix) + 1) ~= '(' && ~isspace(raw(length(prefix) + 1)))
    return
  end
  handled = true;
  tail = strtrim(raw(length(prefix) + 1:end));
  if startsWith(tail, '(') && endsWith(tail, ')')
    tail = tail(2:end - 1);
  end
  try
    args = ti92SplitArguments(tail);
    ti92RequireGraphDrawingCount(args, 2, 'setGraph');
    mode = ti92GraphDrawingTextArgument(args{1});
    setting = ti92GraphDrawingTextArgument(args{2});
    [state, value] = ti92SetGraphSetting(state, mode, setting);
    text = ['"', value, '"'];
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
