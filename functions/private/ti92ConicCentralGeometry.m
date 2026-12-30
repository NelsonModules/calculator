%=============================================================================
function analysis = ti92ConicCentralGeometry(analysis, Q, d, F)
  tolerance = analysis.tolerance;
  center = -0.5 * (Q \ d);
  rhs = -(center.' * Q * center + d.' * center + F);
  values = analysis.principalValues;
  directions = analysis.principalDirections;
  radiiSquared = rhs ./ values;
  analysis.center = center.';
  analysis.principalRadii = sqrt(abs(radiiSquared)).';

  if analysis.determinantQ > 0
    if all(radiiSquared > tolerance)
      analysis = ti92ConicEllipseGeometry(analysis, radiiSquared, directions);
    elseif abs(rhs) <= tolerance
      analysis.type = 'Point';
      analysis.real = true;
      analysis.vertex = center.';
    else
      analysis.type = 'Imaginary ellipse';
    end
  elseif abs(rhs) <= tolerance
    analysis.type = 'Intersecting lines';
    analysis.real = true;
    analysis.asymptotes = ti92ConicIntersectingLines(center, values, directions);
    analysis.lines = analysis.asymptotes;
  else
    analysis = ti92ConicHyperbolaGeometry(analysis, radiiSquared, directions);
  end
end

function analysis = ti92ConicEllipseGeometry(analysis, radiiSquared, directions)
  [majorSquared, major] = max(radiiSquared);
  minor = 3 - major;
  minorSquared = radiiSquared(minor);
  a = sqrt(majorSquared);
  b = sqrt(minorSquared);
  majorDirection = directions(:, major);
  analysis.type = 'Ellipse';
  if abs(diff(radiiSquared)) <= analysis.tolerance
    analysis.type = 'Circle';
  end
  analysis.real = true;
  analysis.semiAxes = [a b];
  analysis.axisDirection = majorDirection.';
  analysis.rotation = atan2(majorDirection(2), majorDirection(1));
  analysis.eccentricity = sqrt(max(0, 1 - minorSquared / majorSquared));
  center = analysis.center(:);
  if analysis.eccentricity <= analysis.tolerance
    analysis.foci = center.';
  else
    focusDistance = a * analysis.eccentricity;
    analysis.foci = [center + focusDistance * majorDirection, ...
      center - focusDistance * majorDirection].';
    offset = a / analysis.eccentricity;
    analysis.directrices = ti92ConicParallelLines(center, majorDirection, offset);
  end
end

function analysis = ti92ConicHyperbolaGeometry(analysis, radiiSquared, directions)
  transverse = find(radiiSquared > 0, 1);
  conjugate = 3 - transverse;
  a = sqrt(radiiSquared(transverse));
  b = sqrt(-radiiSquared(conjugate));
  u = directions(:, transverse);
  v = directions(:, conjugate);
  center = analysis.center(:);
  analysis.type = 'Hyperbola';
  analysis.real = true;
  analysis.semiAxes = [a b];
  analysis.transverseDirection = u.';
  analysis.conjugateDirection = v.';
  analysis.axisDirection = u.';
  analysis.rotation = atan2(u(2), u(1));
  analysis.eccentricity = sqrt(1 + (b / a) ^ 2);
  focusDistance = a * analysis.eccentricity;
  analysis.foci = [center + focusDistance * u, center - focusDistance * u].';
  analysis.directrices = ti92ConicParallelLines(center, u, a / analysis.eccentricity);
  analysis.asymptotes = ti92ConicHyperbolaLines(center, u, v, a, b);
end

function lines = ti92ConicParallelLines(center, direction, offset)
  projection = direction.' * center;
  lines = [direction.' -(projection + offset); direction.' -(projection - offset)];
end

function lines = ti92ConicHyperbolaLines(center, u, v, a, b)
  normal1 = v - (b / a) * u;
  normal2 = v + (b / a) * u;
  lines = [normal1.' -normal1.' * center; normal2.' -normal2.' * center];
end

function lines = ti92ConicIntersectingLines(center, values, directions)
  positive = find(values > 0, 1);
  negative = 3 - positive;
  u = directions(:, positive);
  v = directions(:, negative);
  normal1 = sqrt(values(positive)) * u + sqrt(-values(negative)) * v;
  normal2 = sqrt(values(positive)) * u - sqrt(-values(negative)) * v;
  lines = [normal1.' -normal1.' * center; normal2.' -normal2.' * center];
end
%=============================================================================
