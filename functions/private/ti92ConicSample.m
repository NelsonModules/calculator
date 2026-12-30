%=============================================================================
function points = ti92ConicSample(analysis, count)
  if nargin < 2
    count = 241;
  end
  count = max(25, round(count));
  if strcmp(analysis.type, 'Circle') || strcmp(analysis.type, 'Ellipse')
    points = ti92ConicEllipseSample(analysis, count);
  elseif strcmp(analysis.type, 'Hyperbola')
    points = ti92ConicHyperbolaSample(analysis, count);
  elseif strcmp(analysis.type, 'Parabola')
    points = ti92ConicParabolaSample(analysis, count);
  elseif ~isempty(analysis.lines)
    points = ti92ConicLineSample(analysis.lines, count);
  elseif strcmp(analysis.type, 'Point')
    points = analysis.center;
  else
    error('calculator:Ti:conicGeometryConicHasNoReal', 'This conic has no real sample points.');
  end
end

function points = ti92ConicEllipseSample(analysis, count)
  angle = linspace(0, 2 * pi, count);
  local = [analysis.principalRadii(1) * cos(angle); ...
    analysis.principalRadii(2) * sin(angle)];
  points = (analysis.center(:) + analysis.principalDirections * local).';
end

function points = ti92ConicHyperbolaSample(analysis, count)
  parameter = linspace(-2.2, 2.2, max(13, floor(count / 2)));
  a = analysis.semiAxes(1);
  b = analysis.semiAxes(2);
  u = analysis.transverseDirection(:);
  v = analysis.conjugateDirection(:);
  center = analysis.center(:);
  first = center + u * (a * cosh(parameter)) + v * (b * sinh(parameter));
  second = center - u * (a * cosh(parameter)) + v * (b * sinh(parameter));
  points = [first.'; NaN(1, 2); second.'];
end

function points = ti92ConicParabolaSample(analysis, count)
  p = analysis.parameter;
  span = max(4, 6 * sqrt(p));
  transverse = [-analysis.axisDirection(2); analysis.axisDirection(1)];
  parameter = linspace(-span, span, count);
  points = (analysis.vertex(:) + transverse * parameter + ...
    analysis.axisDirection(:) * (parameter .^ 2 / (4 * p))).';
end

function points = ti92ConicLineSample(lines, count)
  parameter = linspace(-8, 8, count).';
  points = zeros(0, 2);
  for k = 1:size(lines, 1)
    a = lines(k, 1);
    b = lines(k, 2);
    c = lines(k, 3);
    if abs(b) >= abs(a) && abs(b) > 0
      segment = [parameter, -(a * parameter + c) / b];
    elseif abs(a) > 0
      segment = [-(b * parameter + c) / a, parameter];
    else
      continue
    end
    if ~isempty(points)
      points(end + 1, :) = [NaN NaN];
    end
    points = [points; segment];
  end
end
%=============================================================================
