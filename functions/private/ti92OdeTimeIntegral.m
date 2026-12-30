%=============================================================================
function result = ti92OdeTimeIntegral(tValues, yValues)
  widths = diff(tValues);
  averages = (yValues(1:end - 1, :) + yValues(2:end, :)) / 2;
  result = sum(averages .* widths, 1);
end
%=============================================================================
