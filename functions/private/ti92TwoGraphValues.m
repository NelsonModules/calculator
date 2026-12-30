%=============================================================================
function [expression, bounds] = ti92TwoGraphValues(controls, index)
  suffix = num2str(index);
  expression = char(controls.(['twoGraphExpression', suffix]).Value);
  bounds = [controls.(['twoGraphXMin', suffix]).Value, ...
    controls.(['twoGraphXMax', suffix]).Value, ...
    controls.(['twoGraphYMin', suffix]).Value, ...
    controls.(['twoGraphYMax', suffix]).Value];
  if isempty(strtrim(expression))
    error('calculator:Ti:twoGraphExpression', 'Graph expression cannot be empty.');
  end
  if any(~isfinite(bounds)) || bounds(1) >= bounds(2) || bounds(3) >= bounds(4)
    error('calculator:Ti:twoGraphWindow', 'Graph bounds must be finite and increasing.');
  end
end
%=============================================================================
