%=============================================================================
function points = ti92ConicLinePoints(line, limits)
  a = line(1);
  b = line(2);
  c = line(3);
  if abs(b) >= abs(a) && abs(b) > 0
    x = limits(1:2);
    y = -(a * x + c) / b;
  elseif abs(a) > 0
    y = limits(3:4);
    x = -(b * y + c) / a;
  else
    points = zeros(0, 2);
    return
  end
  points = [x(:) y(:)];
end
%=============================================================================
