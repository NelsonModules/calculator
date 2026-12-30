%=============================================================================
function [ok, text, result] = ti92PolynomialCalculate(aText, bText, operation, parameter)
  result = [];
  try
    a = eval(char(aText));
    b = eval(char(bText));
    operation = char(operation);
    if strcmp(operation, 'Characteristic polynomial A')
      if ~isnumeric(a) || ndims(a) ~= 2 || size(a, 1) ~= size(a, 2) || ...
          isempty(a) || any(~isfinite(a(:)))
        error('calculator:Ti:polynomialMatrix', 'A must be a finite square matrix.');
      end
      result = poly(a);
    elseif any(strcmp(operation, {'Fit samples A B', 'Interpolate samples A B'}))
      [x, y] = ti92PolynomialSamples(a, b);
      if strcmp(operation, 'Fit samples A B')
        if ~isscalar(parameter) || parameter < 0 || parameter ~= fix(parameter) || ...
            parameter >= numel(x)
          error('calculator:Ti:polynomialDegreeFitDegreeIntegerFrom', 'Fit degree must be an integer from 0 through sampleCount - 1.');
        end
        result = polyfit(x, y, parameter);
      else
        result = polyfit(x, y, numel(x) - 1);
      end
    else
      a = ti92PolynomialVector(a, 'A');
      if strcmp(operation, 'Roots A')
        result = roots(a);
      elseif strcmp(operation, 'Real roots A')
        values = roots(a);
        result = sort(real(values(abs(imag(values)) <= 1e-10 * max(1, abs(values)))));
      elseif strcmp(operation, 'Evaluate A at x')
        result = polyval(a, parameter);
      elseif strcmp(operation, 'Derivative A')
        result = polyder(a);
      elseif strcmp(operation, 'Integral A')
        result = ti92PolynomialIntegral(a, parameter);
      elseif any(strcmp(operation, {'Add A B', 'Subtract A B', 'Multiply A B', ...
          'Divide A by B', 'Compose A with B'}))
        b = ti92PolynomialVector(b, 'B');
        if strcmp(operation, 'Add A B')
          result = ti92PolynomialBinary(a, b, 1);
        elseif strcmp(operation, 'Subtract A B')
          result = ti92PolynomialBinary(a, b, -1);
        elseif strcmp(operation, 'Multiply A B')
          result = conv(a, b);
        elseif strcmp(operation, 'Divide A by B')
          [quotient, remainder] = ti92PolynomialDivide(a, b);
          result = struct('quotient', quotient, 'remainder', remainder);
        else
          result = ti92PolynomialCompose(a, b);
        end
      elseif strcmp(operation, 'From roots A')
        result = poly(a);
      elseif strcmp(operation, 'Companion matrix A')
        result = ti92PolynomialCompanion(a);
      elseif strcmp(operation, 'Newton root near x')
        result = ti92PolynomialRootNear(a, parameter);
      elseif strcmp(operation, 'Extrema A')
        locations = roots(polyder(a));
        locations = sort(real(locations(abs(imag(locations)) <= 1e-10 * max(1, abs(locations)))));
        result = [locations(:) polyval(a, locations(:))];
      elseif strcmp(operation, 'Shift A(x+p)')
        result = ti92PolynomialCompose(a, [1 parameter]);
      elseif strcmp(operation, 'Scale A(p*x)')
        powers = numel(a) - 1:-1:0;
        result = a .* parameter .^ powers;
      elseif strcmp(operation, 'Definite integral over B')
        if ~isnumeric(b) || ~isreal(b) || numel(b) ~= 2 || any(~isfinite(b))
          error('calculator:Ti:polynomialBounds', 'B must contain two finite bounds.');
        end
        integrated = ti92PolynomialIntegral(a, 0);
        result = polyval(integrated, b(2)) - polyval(integrated, b(1));
      else
        error('calculator:Ti:polynomialOperation', 'Unknown polynomial operation: %s', operation);
      end
    end
    text = ti92PolynomialResultText(operation, result);
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function [x, y] = ti92PolynomialSamples(x, y)
  if ~isnumeric(x) || ~isnumeric(y) || ~isreal(x) || ~isreal(y) || ...
      ~isvector(x) || ~isvector(y) || numel(x) ~= numel(y) || numel(x) < 2
    error('calculator:Ti:polynomialSamplesBRealSampleVectors', 'A and B must be real sample vectors with matching lengths.');
  end
  x = x(:).';
  y = y(:).';
  if any(~isfinite(x)) || any(~isfinite(y)) || numel(unique(x)) ~= numel(x)
    error('calculator:Ti:polynomialSamplesSampleValuesFiniteValues', 'Sample values must be finite and A values must be unique.');
  end
end

function text = ti92PolynomialResultText(operation, result)
  if isstruct(result) && isfield(result, 'quotient') && isfield(result, 'remainder')
    text = ['quotient:', sprintf('\n'), ti92FormatValue(result.quotient), ...
    sprintf('\n'), 'remainder:', sprintf('\n'), ti92FormatValue(result.remainder)];
  else
    text = [operation, ':', sprintf('\n'), ...
    ti92FormatValue(result, 'Normal', 12, 'Rectangular', 'RAD', 'Rectangular')];
  end
end
%=============================================================================
