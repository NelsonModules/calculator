%=============================================================================
function text = ti92DisplayCatalogDescription(value)
  text = '';
  if startsWith(lower(value), '0b') || startsWith(lower(value), '0h')
    text = 'Enter a signed 32-bit binary or hexadecimal integer literal.';
  elseif endsWith(value, '4DD')
    text = 'Display an angle as decimal degrees using the selected angle mode.';
  elseif endsWith(value, '4DMS')
    text = 'Display an angle in degrees, minutes, and seconds.';
  elseif endsWith(value, '4Polar')
    text = 'Display a vector or complex value in polar coordinates without changing ans.';
  elseif endsWith(value, '4Rect')
    text = 'Display a polar or spherical vector in rectangular coordinates.';
  elseif endsWith(value, '4Cylind')
    text = 'Display a three-value Cartesian vector in cylindrical coordinates.';
  elseif endsWith(value, '4Sphere')
    text = 'Display a three-value Cartesian vector in spherical coordinates.';
  elseif endsWith(value, '4Bin')
    text = 'Display a finite integer in signed 32-bit binary form.';
  elseif endsWith(value, '4Dec')
    text = 'Display a binary, hexadecimal, or decimal integer in decimal form.';
  elseif endsWith(value, '4Hex')
    text = 'Display a finite integer in signed 32-bit hexadecimal form.';
  end
end
%=============================================================================
