%=============================================================================
function angle = ti92AngleToRadians(angle, angleMode)
  if ~isscalar(angle) || ~isfinite(angle) || ~isreal(angle)
    error('calculator:Ti:angleAngleParameterFiniteReal', 'Angle parameter must be a finite real scalar.');
  end
  if strcmpi(angleMode, 'DEG')
    angle = angle * pi / 180;
  elseif strcmpi(angleMode, 'GRAD')
    angle = angle * pi / 200;
  end
end
%=============================================================================
