%=============================================================================
function ti92RequireGraphDrawingCount(arguments, allowed, name)
  if ~any(numel(arguments) == allowed)
    error('calculator:Ti:graphDrawingArgumentsSReceivedInvalidNumber', '%s received an invalid number of arguments.', name);
  end
end
%=============================================================================
