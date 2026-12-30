%=============================================================================
function output = ti92NumericTrig(operation, input, angleMode)
  if ~isnumeric(input) && ~islogical(input)
    error('calculator:Ti:trigValueTrigonometricInputNumeric', 'Trigonometric input must be numeric.');
  elseif any(~isfinite(input(:)))
    error('calculator:Ti:trigValueTrigonometricInputContainFinite', 'Trigonometric input must contain finite numeric values.');
  end
  matrixInput = ismatrix(input) && ~isvector(input);
  if matrixInput && size(input, 1) ~= size(input, 2)
    error('calculator:Ti:trigMatrixTrigonometricMatrixInputSquare', 'A trigonometric matrix input must be square.');
  end
  direct = any(strcmp(operation, {'sin', 'cos', 'tan'}));
  inverse = any(strcmp(operation, {'asin', 'acos', 'atan'}));
  if direct
    radians = inputToRadians(input, angleMode);
    output = evaluateFunction(operation, radians, matrixInput);
  elseif inverse
    radians = evaluateFunction(operation, input, matrixInput);
    output = outputFromRadians(radians, angleMode);
  else
    output = evaluateFunction(operation, input, matrixInput);
  end
end

function output = evaluateFunction(operation, input, matrixInput)
  if matrixInput
    output = ti92MatrixTrig(operation, input);
  else
    output = feval(operation, input);
  end
end

function radians = inputToRadians(input, mode)
  radians = input;
  if strcmp(mode, 'DEG')
    radians = input * pi / 180;
  elseif strcmp(mode, 'GRAD')
    radians = input * pi / 200;
  end
end

function output = outputFromRadians(radians, mode)
  output = radians;
  if strcmp(mode, 'DEG')
    output = radians * 180 / pi;
  elseif strcmp(mode, 'GRAD')
    output = radians * 200 / pi;
  end
end
%=============================================================================
