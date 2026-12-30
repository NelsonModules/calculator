%=============================================================================
function angle = ti92AngleFromRadians(angle, angleMode)
  if strcmpi(angleMode, 'DEG')
    angle = angle * 180 / pi;
  elseif strcmpi(angleMode, 'GRAD')
    angle = angle * 200 / pi;
  end
end
%=============================================================================
