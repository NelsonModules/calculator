%=============================================================================
function output = Part(expression, index)
  narginchk(1, 2);
  if nargin < 2
    index = -1;
  end
  if ~isnumeric(index) || ~isscalar(index) || ~isfinite(index) || ...
      index ~= round(index) || index < -1
    error('calculator:Ti:partIndexPartIndexNonnegativeInteger', 'part index must be a nonnegative integer.');
  end
  if isnumeric(expression) || islogical(expression)
    output = ti92AtomicPart(expression, index);
    return
  elseif ~(ischar(expression) || (isstring(expression) && isscalar(expression)))
    error('calculator:Ti:partExpressionPartRequiresScalarExpression', 'part requires a scalar expression or expression text.');
  end
  code = ["import sympy as sp", ...
  "source = str(input_expr).replace('^', '**')", ...
  "scope = {'pi': sp.pi, 'e': sp.E, 'i': sp.I}", ...
  "value = sp.simplify(sp.sympify(source, locals=scope))", ...
  "args = list(value.args)", ...
  "position = int(part_index)", ...
  "operator = '+' if value.is_Add else '*' if value.is_Mul else '^' if value.is_Pow else value.func.__name__ if args else sp.sstr(value)", ...
  "result = str(len(args)) if position < 0 else operator if position == 0 else sp.sstr(args[position - 1])", ...
  "output_text = result"];
  try
    result = pyrun(code, "output_text", ...
    'input_expr', char(expression), 'part_index', index);
    output = char(result);
  catch e
    error('calculator:Ti:partExpression', e.message);
  end
  if index < 0
    output = str2double(output);
  elseif index > 0
    numeric = str2double(output);
    if ~isnan(numeric)
      output = numeric;
    end
  end
end

function output = ti92AtomicPart(expression, index)
  if ~isscalar(expression)
    error('calculator:Ti:partExpressionNumericPartInputScalar', 'Numeric part input must be scalar.');
  elseif index < 0
    output = 0;
  elseif index == 0
    output = num2str(expression, 15);
  else
    error('calculator:Ti:partIndexAtomicExpressionHasNo', 'An atomic expression has no operands.');
  end
end
%=============================================================================
