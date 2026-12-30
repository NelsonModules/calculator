%=============================================================================
function analysis = ti92ConicParabolicGeometry(analysis, d, F)
  tolerance = analysis.tolerance;
  values = analysis.principalValues;
  directions = analysis.principalDirections;
  curved = find(abs(values) > tolerance, 1);
  axisIndex = 3 - curved;
  lambda = values(curved);
  u = directions(:, curved);
  v = directions(:, axisIndex);
  ds = u.' * d;
  dt = v.' * d;
  s0 = -ds / (2 * lambda);
  constant = F - ds ^ 2 / (4 * lambda);

  if abs(dt) > tolerance
    t0 = -constant / dt;
    vertex = u * s0 + v * t0;
    parameter = -dt / (4 * lambda);
    analysis.type = 'Parabola';
    analysis.real = true;
    analysis.vertex = vertex.';
    axisDirection = sign(parameter) * v;
    analysis.axisDirection = axisDirection.';
    analysis.rotation = atan2(axisDirection(2), axisDirection(1));
    analysis.parameter = abs(parameter);
    analysis.eccentricity = 1;
    analysis.foci = (vertex + analysis.parameter * axisDirection).';
    directrixOffset = axisDirection.' * vertex - analysis.parameter;
    analysis.directrices = [axisDirection.' -directrixOffset];
    return
  end

  rootSquared = -constant / lambda;
  if rootSquared > tolerance
    offset = sqrt(rootSquared);
    analysis.type = 'Parallel lines';
    analysis.real = true;
    analysis.lines = [u.' -(s0 + offset); u.' -(s0 - offset)];
  elseif abs(rootSquared) <= tolerance
    analysis.type = 'Double line';
    analysis.real = true;
    analysis.lines = [u.' -s0];
  else
    analysis.type = 'Imaginary parallel lines';
  end
end
%=============================================================================
