%=============================================================================
function value = ti92GraphDrawingArgumentValue(text)
  try
    value = evalin('base', char(text));
  catch
    error('calculator:Ti:graphDrawingArgumentsUnableEvaluateDrawingArgument', 'Unable to evaluate drawing argument: %s.', char(text));
  end
end
%=============================================================================
