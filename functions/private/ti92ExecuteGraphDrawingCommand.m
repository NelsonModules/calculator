%=============================================================================
function [state, text, value, refresh] = ...
    ti92ExecuteGraphDrawingCommand(state, command, arguments)
  value = [];
  refresh = true;
  text = 'Done';
  if strcmp(command, 'clrdraw')
    ti92RequireGraphDrawingCount(arguments, 0, 'ClrDraw');
    state.graphDrawObjects = ti92EmptyGraphDrawings();
  elseif strcmp(command, 'clrgraph')
    ti92RequireGraphDrawingCount(arguments, 0, 'ClrGraph');
    state = ti92ClearCommandGraphs(state);
    refresh = false;
  elseif strcmp(command, 'graph')
    ti92RequireGraphDrawingCount(arguments, 1, 'Graph');
    state = ti92AddCommandGraph(state, arguments{1});
  elseif any(strcmp(command, {'pxltest', 'pttest'}))
    [value, text] = ti92TestGraphPoints(state, command, arguments);
    refresh = false;
  elseif any(strcmp(command, {'pxlon', 'pxloff', 'pxlchg', ...
      'pton', 'ptoff', 'ptchg'}))
    state = ti92ApplyGraphPointCommand(state, command, arguments);
  elseif any(strcmp(command, {'pxltext', 'pttext'}))
    state = ti92ApplyGraphTextCommand(state, command, arguments);
  elseif any(strcmp(command, {'line', 'linehorz', 'linevert', 'circle', ...
      'linetan', 'drawslp'}))
    object = ti92GraphLineCommandObject(state, command, arguments);
    state.graphDrawObjects(end + 1) = object;
  elseif any(strcmp(command, {'pxlline', 'pxlhorz', 'pxlvert', 'pxlcrcl'}))
    object = ti92GraphPixelCommandObject(command, arguments);
    state.graphDrawObjects(end + 1) = object;
  else
    object = ti92GraphExpressionCommandObject(state, command, arguments);
    state.graphDrawObjects(end + 1) = object;
  end
end

function state = ti92ClearCommandGraphs(state)
  data = state.controls.graphFunctionTable.Data;
  for k = 1:size(data, 1)
    data{k, 1} = false;
    data{k, 3} = '';
  end
  state.controls.graphFunctionTable.Data = data;
  state.controls.graphExpression.Value = '';
  state.graphQuickSnapshot = '';
end

function state = ti92AddCommandGraph(state, expression)
  expression = strtrim(char(expression));
  if isempty(expression)
    error('calculator:Ti:graphDrawingArgumentsGraphRequiresExpression', 'Graph requires an expression.');
  end
  current = strtrim(char(state.controls.graphExpression.Value));
  if isempty(current)
    current = expression;
  else
    current = [current, '; ', expression];
  end
  state.controls.graphExpression.Value = current;
  state.graphQuickSnapshot = '';
end
%=============================================================================
