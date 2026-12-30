%=============================================================================
function result = ti92CalculusBasic(fn, point, lower, upper, operation, parameter)
  if strcmp(operation, 'derivative')
    result = ti92NumericDerivative(fn, point, 1);
  elseif strcmp(operation, 'secondderivative')
    result = ti92NumericDerivative(fn, point, 2);
  elseif strcmp(operation, 'nthderivative')
    result = ti92NumericDerivative(fn, point, parameter);
  elseif strcmp(operation, 'integral')
    ti92RequireCalculusRange(lower, upper);
    result = integral(fn, lower, upper);
  elseif strcmp(operation, 'root')
    result = fzero(fn, point);
    result = ti92RefineRoot(fn, result, 3);
  elseif any(strcmp(operation, {'minimum', 'maximum'}))
    ti92RequireCalculusRange(lower, upper);
    if strcmp(operation, 'minimum')
      [location, value] = fminbnd(fn, lower, upper);
      result = [location value];
    else
      [location, negativeValue] = fminbnd(@(value) -fn(value), lower, upper);
      result = [location -negativeValue];
    end
  elseif any(strcmp(operation, {'sum', 'product'}))
    values = ceil(lower):floor(upper);
    if isempty(values)
      error('calculator:Ti:calculusRangeIntegerRangeEmpty', 'Integer range is empty.');
    end
    if strcmp(operation, 'sum')
      result = sum(fn(values));
    else
      result = prod(fn(values));
    end
  elseif any(strcmp(operation, {'leftlimit', 'rightlimit', 'twosidedlimit'}))
    result = ti92CalculusLimitOperation(fn, point, operation);
  else
    ti92RequireCalculusRange(lower, upper);
    derivative = @(value) ti92NumericDerivative(fn, value, 1);
    result = integral(@(value) sqrt(1 + derivative(value).^2), lower, upper);
  end
end

function result = ti92CalculusLimitOperation(fn, point, operation)
  left = ti92NumericLimit(fn, point, -1);
  right = ti92NumericLimit(fn, point, 1);
  if strcmp(operation, 'leftlimit')
    result = left;
  elseif strcmp(operation, 'rightlimit')
    result = right;
  elseif abs(left - right) <= 1e-6 * max([1 abs(left) abs(right)])
    result = (left + right) / 2;
  else
    error('calculator:Ti:calculusLimit', 'Left and right limits do not agree.');
  end
end
%=============================================================================
