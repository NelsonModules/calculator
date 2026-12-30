%=============================================================================
function result = ti92PolynomialBinary(a, b, sign)
  count = max(numel(a), numel(b));
  a = [zeros(1, count - numel(a)) a];
  b = [zeros(1, count - numel(b)) b];
  result = ti92PolynomialTrim(a + sign * b);
end
%=============================================================================
