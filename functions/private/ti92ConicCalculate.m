%=============================================================================
function [result, analysis] = ti92ConicCalculate(coefficients, operation, point)
  analysis = ti92ConicAnalyze(coefficients);
  operation = char(operation);
  if strcmp(operation, 'Classify')
    result = analysis.type;
  elseif strcmp(operation, 'Invariants')
    result = struct('discriminant', analysis.discriminant, ...
    'determinantQ', analysis.determinantQ, ...
    'determinantM', analysis.determinantM, 'rankQ', analysis.rankQ, ...
    'rotation', analysis.rotation);
  elseif strcmp(operation, 'Center / vertex')
    result = ti92ConicCenterOrVertex(analysis);
  elseif strcmp(operation, 'Axes / parameter')
    result = ti92ConicAxesResult(analysis);
  elseif strcmp(operation, 'Eccentricity')
    result = ti92ConicRequired(analysis.eccentricity, ...
    'Eccentricity is not defined for this conic.');
  elseif strcmp(operation, 'Foci')
    result = ti92ConicRequired(analysis.foci, 'No finite focus is available.');
  elseif strcmp(operation, 'Directrices')
    result = ti92ConicRequired(analysis.directrices, ...
    'No finite directrix is available.');
  elseif strcmp(operation, 'Asymptotes')
    result = ti92ConicRequired(analysis.asymptotes, 'No asymptote is available.');
  elseif strcmp(operation, 'Evaluate at point')
    point = ti92ConicVector(point, 2, 'Point');
    result = ti92ConicEvaluate(analysis.coefficients, point);
  elseif strcmp(operation, 'Tangent at point')
    point = ti92ConicVector(point, 2, 'Point');
    result = ti92ConicTangent(analysis.coefficients, point);
  elseif strcmp(operation, 'Sample points')
    result = ti92ConicSample(analysis, 241);
  elseif strcmp(operation, 'Full report')
    result = analysis;
  else
    error('calculator:Ti:conicOperation', 'Unknown conic operation.');
  end
end

function value = ti92ConicCenterOrVertex(analysis)
  if ~isempty(analysis.center)
    value = analysis.center;
  elseif ~isempty(analysis.vertex)
    value = analysis.vertex;
  else
    error('calculator:Ti:conicGeometryNoFiniteCenterVertex', 'No finite center or vertex is available.');
  end
end

function value = ti92ConicAxesResult(analysis)
  if strcmp(analysis.type, 'Parabola')
    value = struct('parameter', analysis.parameter, ...
    'axisDirection', analysis.axisDirection);
  elseif ~isempty(analysis.semiAxes)
    value = struct('semiAxes', analysis.semiAxes, ...
    'axisDirection', analysis.axisDirection, 'rotation', analysis.rotation);
  else
    error('calculator:Ti:conicGeometryNoFiniteAxesAvailable', 'No finite axes are available.');
  end
end

function value = ti92ConicRequired(value, message)
  if isempty(value) || (isscalar(value) && isnumeric(value) && isnan(value))
    error('calculator:Ti:conicGeometry', message);
  end
end

function value = ti92ConicEvaluate(coefficients, point)
  x = point(1);
  y = point(2);
  value = coefficients * [x ^ 2; x * y; y ^ 2; x; y; 1];
end

function line = ti92ConicTangent(coefficients, point)
  residual = ti92ConicEvaluate(coefficients, point);
  tolerance = 1e-7 * max(1, norm(coefficients, inf));
  if abs(residual) > tolerance
    error('calculator:Ti:conicPointPointNotConic', 'The point is not on the conic.');
  end
  x = point(1);
  y = point(2);
  gradient = [2 * coefficients(1) * x + coefficients(2) * y + coefficients(4), ...
    coefficients(2) * x + 2 * coefficients(3) * y + coefficients(5)];
  if norm(gradient) <= tolerance
    error('calculator:Ti:conicPointTangentUndefinedAtPoint', 'The tangent is undefined at this point.');
  end
  line = [gradient -gradient * point(:)];
end
%=============================================================================
