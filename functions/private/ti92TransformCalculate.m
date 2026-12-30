%=============================================================================
function [ok, text, result, xValues, plotLabel] = ...
  ti92TransformCalculate(aText, bText, operation, parameter)
  result = [];
  xValues = [];
  plotLabel = '';
  try
    operation = char(operation);
    if any(strcmp(operation, {'Laplace transform', 'Inverse Laplace', ...
        'Fourier transform', 'Inverse Fourier'}))
      [ok, text, result] = ti92TransformSymbolic(aText, operation, bText);
      return
    end
    a = eval(char(aText));
    a = ti92TransformVector(a, 'Signal A');
    if any(strcmp(operation, {'Convolution', 'Cross-correlation', ...
        'Circular convolution'}))
      b = eval(char(bText));
      b = ti92TransformVector(b, 'Signal B');
    else
      b = [];
    end
    [result, xValues, plotLabel] = ...
    ti92TransformNumeric(a, b, operation, parameter);
    text = 'Transform calculated.';
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function value = ti92TransformVector(value, name)
  if ~isnumeric(value) || ~isvector(value) || isempty(value) || ...
    any(~isfinite(value(:)))
    error('calculator:Ti:transformVector', '%s must be a nonempty finite numeric vector.', name);
  end
  value = value(:).';
end
%=============================================================================
