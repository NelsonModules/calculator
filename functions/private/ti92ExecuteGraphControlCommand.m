%=============================================================================
function [state, text, refresh, afterPlot] = ...
    ti92ExecuteGraphControlCommand(state, command, arguments)
  text = 'Done';
  refresh = true;
  afterPlot = '';
  if any(strcmp(command, {'fnon', 'fnoff'}))
    state = ti92SetGraphFunctionsEnabled(state, command, arguments);
    refresh = false;
  elseif strcmp(command, 'style')
    state = ti92SetGraphFunctionStyle(state, arguments);
    refresh = false;
  elseif strcmp(command, 'zoombox')
    ti92RequireGraphDrawingCount(arguments, 0, 'ZoomBox');
    afterPlot = 'zoombox';
  elseif startsWith(command, 'zoom')
    [state, refresh, text] = ti92ApplyGraphZoomCommand(state, command);
  elseif strcmp(command, 'trace')
    ti92RequireGraphDrawingCount(arguments, 0, 'Trace');
    afterPlot = 'trace';
  elseif strcmp(command, 'dispg')
    ti92RequireGraphDrawingCount(arguments, 0, 'DispG');
  else
    ti92RequireGraphDrawingCount(arguments, 1, 'DrwCtour');
    state.controls.advancedGraphMode.Value = 'Contour';
    state.controls.advancedExpression1.Value = state.controls.surfaceExpression.Value;
    state.controls.advancedExpression2.Value = char(arguments{1});
    range = state.controls.surfaceRange.Value;
    state.controls.advancedStart.Value = -range;
    state.controls.advancedEnd.Value = range;
    state.graphCommandTarget = 'advanced';
  end
end
%=============================================================================
