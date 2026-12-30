%=============================================================================
function [ok, text, result] = ti92VectorComplexCalculate( ...
    aText, bText, operation, parameter, angleMode)
  result = [];
  try
    a = eval(char(aText));
    b = eval(char(bText));
    operation = char(operation);
    coordinateOperations = {'Cartesian to polar', 'Polar to Cartesian', ...
    'Cartesian to cylindrical', 'Cylindrical to Cartesian', ...
    'Cartesian to spherical', 'Spherical to Cartesian'};
    complexOperations = {'Complex magnitude', 'Complex phase', ...
    'Complex conjugate', 'Complex real part', 'Complex imaginary part', ...
    'Complex to polar', 'Complex from polar', 'Complex roots'};
    if any(strcmp(operation, coordinateOperations))
      result = ti92CoordinateOperation(a, operation, angleMode);
    elseif any(strcmp(operation, complexOperations))
      result = ti92ComplexOperation(a, operation, parameter, angleMode);
    else
      result = ti92VectorOperation(a, b, operation, parameter, angleMode);
    end
    text = [operation, ':', sprintf('\n'), ...
    ti92FormatValue(result, 'Normal', 12, 'Rectangular', angleMode, 'Rectangular')];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
