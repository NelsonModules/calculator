%=============================================================================
function value = ti92OdeEvaluateSlope(t, y, expression)
  value = eval(char(expression));
  value = value(:);
  if numel(value) ~= numel(y) || any(~isfinite(value))
    error('calculator:Ti:odeSlope', 'The ODE slope must return one finite value per state variable.');
  end
end
%=============================================================================
