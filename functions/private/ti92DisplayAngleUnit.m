%=============================================================================
function unit = ti92DisplayAngleUnit(angleMode)
  unit = 'rad';
  if strcmpi(angleMode, 'DEG')
    unit = 'deg';
  elseif strcmpi(angleMode, 'GRAD')
    unit = 'grad';
  end
end
%=============================================================================
