%=============================================================================
function [ok, text, result] = ti92ProbabilityCalculate(mode, x, p1, p2)
  result = [];
  try
    mode = char(mode);
    [distribution, operation] = ti92ProbabilityModeSpec(mode);
    [prefix, parameters] = ti92ProbabilitySpec(distribution, p1, p2);
    result = feval([prefix, operation], x, parameters{:});
    text = ['result = ', num2str(result, 15)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
