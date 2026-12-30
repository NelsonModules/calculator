%=============================================================================
function analysis = ti92ConicAnalyze(coefficients)
  coefficients = ti92ConicVector(coefficients, 6, 'Coefficients');
  analysis = ti92ConicEmptyAnalysis(coefficients);
  A = coefficients(1);
  B = coefficients(2);
  C = coefficients(3);
  d = coefficients(4:5).';
  F = coefficients(6);
  Q = [A B / 2; B / 2 C];
  M = [Q d / 2; d.' / 2 F];
  tolerance = 1e-10 * max(1, norm(coefficients, inf));
  [directions, valuesMatrix] = eig(Q);
  values = real(diag(valuesMatrix));

  analysis.discriminant = B ^ 2 - 4 * A * C;
  analysis.determinantQ = det(Q);
  analysis.determinantM = det(M);
  analysis.rankQ = sum(abs(values) > tolerance);
  analysis.principalValues = values;
  analysis.principalDirections = real(directions);
  analysis.tolerance = tolerance;

  if analysis.rankQ == 2
    analysis = ti92ConicCentralGeometry(analysis, Q, d, F);
  elseif analysis.rankQ == 1
    analysis = ti92ConicParabolicGeometry(analysis, d, F);
  elseif norm(d) > tolerance
    analysis.type = 'Line';
    analysis.real = true;
    analysis.lines = [d.' F];
  elseif abs(F) <= tolerance
    analysis.type = 'Whole plane';
    analysis.real = true;
  end
end
%=============================================================================
