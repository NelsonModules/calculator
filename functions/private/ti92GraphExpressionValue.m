%=============================================================================
function value = ti92GraphExpressionValue(expression, x)
  expression = ti92RewriteAverageRateCalls(expression);
  value = eval(char(expression));
  if isscalar(value) && ~isscalar(x)
    value = repmat(value, size(x));
  end
end
%=============================================================================
