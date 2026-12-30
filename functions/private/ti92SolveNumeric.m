%=============================================================================
function [ok, text, root] = ti92SolveNumeric(expression, guess)
  root = [];
  try
    fun = @(x) ti92SolverScalarValue(x, expression, 'x');
    root = fzero(fun, guess);
    root = ti92RefineRoot(fun, root, 3);
    residual = fun(root);
    text = ['x = ', num2str(root, 15), sprintf('\n'), ...
    'residual = ', num2str(residual, 6)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
