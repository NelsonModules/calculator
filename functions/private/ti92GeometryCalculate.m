%=============================================================================
function [ok, text, result] = ti92GeometryCalculate(aText, bText, command)
  result = [];
  try
    a = eval(char(aText));
    b = eval(char(bText));
    if ~isnumeric(a) || ~isnumeric(b) || numel(a) ~= 2 || numel(b) ~= 2
      error('calculator:Ti:geometryPointPointsContainExactlyTwo', 'Points must contain exactly two coordinates.');
    end
    a = a(:)';
    b = b(:)';
    if strcmp(command, 'distance')
      result = norm(b - a);
      text = ['distance = ', num2str(result, 15)];
    elseif strcmp(command, 'midpoint')
      result = (a + b) / 2;
      text = ['midpoint = ', mat2str(result)];
    elseif strcmp(command, 'line')
      result = [a(2) - b(2), b(1) - a(1), a(1) * b(2) - b(1) * a(2)];
      text = sprintf('line: %.12g*x + %.12g*y + %.12g = 0', result);
    elseif strcmp(command, 'circle')
      result = [a, norm(b - a)];
      text = sprintf('circle: center=(%.12g, %.12g), radius=%.12g', result);
    elseif strcmp(command, 'slope')
      delta = b - a;
      if delta(1) == 0
        result = Inf;
      else
        result = delta(2) / delta(1);
      end
      text = ['slope = ', num2str(result, 15)];
    elseif strcmp(command, 'angle')
      delta = b - a;
      result = atan2(delta(2), delta(1));
      text = sprintf('angle = %.12g rad = %.12g deg', result, result * 180 / pi);
    elseif strcmp(command, 'bisector')
      delta = b - a;
      midpoint = (a + b) / 2;
      result = [delta, -dot(delta, midpoint)];
      text = sprintf('bisector: %.12g*x + %.12g*y + %.12g = 0', result);
    else
      error('calculator:Ti:geometryCommand', 'Unknown geometry command: %s', command);
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
