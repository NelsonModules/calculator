%=============================================================================
function result = ti92CalculusCore(fn, point, lower, upper, operation, parameter)
  basic = {'derivative', 'secondderivative', 'nthderivative', 'integral', ...
  'root', 'minimum', 'maximum', 'sum', 'product', 'leftlimit', 'rightlimit', ...
  'twosidedlimit', 'arclength'};
  if any(strcmp(operation, basic))
    result = ti92CalculusBasic(fn, point, lower, upper, operation, parameter);
  else
    result = ti92CalculusAdvanced(fn, point, lower, upper, operation, parameter);
  end
end
%=============================================================================
