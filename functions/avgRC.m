%=============================================================================
function output = avgRC(expression, point, step)
  narginchk(2, 3);
  if nargin < 3
    step = 0.001;
  end
  if ~isa(expression, 'function_handle')
    error('calculator:Ti:avgRCExpression', 'The expression must be supplied as a function handle.');
  elseif ~isnumeric(point) || ~isreal(point)
    error('calculator:Ti:avgRCPoint', 'The evaluation point must be real numeric data.');
  elseif ~isnumeric(step) || ~isreal(step) || ~isscalar(step) || ...
      ~isfinite(step) || step == 0
    error('calculator:Ti:avgRCStep', 'The step must be a finite nonzero real scalar.');
  end
  first = expression(point);
  second = expression(point + step);
  if ~isnumeric(first) || ~isnumeric(second) || ~isequal(size(first), size(second))
    error('calculator:Ti:avgRCResult', 'The expression must return equally sized numeric results.');
  end
  output = (second - first) ./ step;
end
%=============================================================================
