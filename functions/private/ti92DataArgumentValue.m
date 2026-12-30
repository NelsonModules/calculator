%=============================================================================
function value = ti92DataArgumentValue(text)
  expression = ti92BasicExpression(char(text));
  try
    value = evalin('base', expression);
  catch
    error('calculator:Ti:dataArgument', 'Unable to evaluate data argument: %s.', char(text));
  end
end
%=============================================================================
