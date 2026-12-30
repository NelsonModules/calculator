%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92ApplicationCommand(state, expression)
  handlers = {@ti92GraphDatabaseCommand, @ti92GraphPictureCommand, ...
  @ti92GraphDrawingCommand, @ti92GraphControlCommand, ...
  @ti92GraphEnvironmentCommand, @ti92TableCommand, ...
  @ti92DataStatisticsCommand, @ti92MatrixInstructionCommand, @ti92VariableCommand, ...
  @ti92LinkCommand, @ti92SystemCommand, @ti92CustomMenuCommand};
  handled = false;
  ok = false;
  text = '';
  value = [];
  for k = 1:numel(handlers)
    [handled, state, ok, text, value] = handlers{k}(state, expression);
    if handled
      return
    end
  end
end
%=============================================================================
