%=============================================================================
function value = ti92GraphPictureArgumentValue(text, defaultValue)
  if isempty(text)
    value = defaultValue;
    return
  end
  try
    value = evalin('base', char(text));
  catch
    error('calculator:Ti:graphPictureArgumentsUnableEvaluateGraphPicture', 'Unable to evaluate graph picture argument: %s.', char(text));
  end
end
%=============================================================================
