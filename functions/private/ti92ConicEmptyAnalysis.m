%=============================================================================
function analysis = ti92ConicEmptyAnalysis(coefficients)
  analysis = struct();
  analysis.coefficients = coefficients;
  analysis.type = 'Empty';
  analysis.real = false;
  analysis.discriminant = coefficients(2) ^ 2 - 4 * coefficients(1) * coefficients(3);
  analysis.determinantQ = 0;
  analysis.determinantM = 0;
  analysis.rankQ = 0;
  analysis.center = [];
  analysis.vertex = [];
  analysis.rotation = NaN;
  analysis.principalValues = [];
  analysis.principalDirections = [];
  analysis.principalRadii = [];
  analysis.semiAxes = [];
  analysis.axisDirection = [];
  analysis.transverseDirection = [];
  analysis.conjugateDirection = [];
  analysis.parameter = NaN;
  analysis.eccentricity = NaN;
  analysis.foci = [];
  analysis.directrices = zeros(0, 3);
  analysis.asymptotes = zeros(0, 3);
  analysis.lines = zeros(0, 3);
  analysis.tolerance = 0;
end
%=============================================================================
