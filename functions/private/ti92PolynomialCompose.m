%=============================================================================
function result = ti92PolynomialCompose(outer, inner)
  result = outer(1);
  for k = 2:numel(outer)
    result = conv(result, inner);
    result(end) = result(end) + outer(k);
    result = ti92PolynomialTrim(result);
  end
end
%=============================================================================
