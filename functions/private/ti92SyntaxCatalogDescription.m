%=============================================================================
function text = ti92SyntaxCatalogDescription(value)
  lowerValue = lower(strtrim(value));
  hasRelation = ~isempty(regexp(lowerValue, '<=|>=|~=|!=|=|<|>', 'once'));
  hasLogic = ~isempty(regexp(lowerValue, '\<(and|or|xor|not)\>', 'once'));
  if hasRelation && hasLogic
    text = 'Combine scalar, array, or symbolic conditions with Boolean logic.';
    return
  end
  trigNames = {'sin(', 'cos(', 'tan(', 'asin(', 'acos(', 'atan(', ...
    'sinh(', 'cosh(', 'tanh(', 'asinh(', 'acosh(', 'atanh('};
  if any(startsWith(value, trigNames))
    text = 'Evaluate a circular or hyperbolic function for a scalar, list, or square matrix.';
    return
  elseif startsWith(value, 'e^(') || startsWith(value, 'exp(')
    text = 'Raise e to a scalar, list, or square-matrix power.';
    return
  elseif startsWith(value, '10^(')
    text = 'Raise 10 to a scalar, list, or square-matrix power.';
    return
  elseif startsWith(value, 'ln(')
    text = 'Evaluate the natural logarithm of a number, list, or square matrix.';
    return
  elseif startsWith(value, 'log(')
    text = 'Evaluate the base-10 logarithm of a number, list, or square matrix.';
    return
  end
  if any(strcmp(value, {'2pi', '4 sin(pi/2)', '5(1+2)', ...
      '(1+2)5', '[1,2]a', '2(a)'}))
    text = 'Multiply adjacent numbers, variables, functions, vectors, or groups.';
    return
  end
  text = ti92BitwiseCatalogDescription(value);
  if isempty(text)
    text = ti92DisplayCatalogDescription(value);
  end
end
%=============================================================================
