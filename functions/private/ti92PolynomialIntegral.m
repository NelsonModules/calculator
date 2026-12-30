%=============================================================================
function coefficients = ti92PolynomialIntegral(coefficients, constant)
  powers = numel(coefficients):-1:1;
  coefficients = [coefficients ./ powers constant];
end
%=============================================================================
