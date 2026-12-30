%=============================================================================
function result = ti92SolverExtremum(fn, minimum, maximum, command)
  if strcmp(command, 'minimum')
    [location, value] = fminbnd(fn, minimum, maximum);
  else
    [location, negative] = fminbnd(@(x) -fn(x), minimum, maximum);
    value = -negative;
  end
  result = [location value];
end
%=============================================================================
