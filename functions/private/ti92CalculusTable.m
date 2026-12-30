%=============================================================================
function result = ti92CalculusTable(fn, lower, upper, operation, count)
  count = ti92CalculusCount(count, 2, 2000, 'Table points');
  xValues = linspace(lower, upper, count).';
  if strcmp(operation, 'functiontable')
    yValues = fn(xValues);
    result = [xValues yValues(:)];
  elseif strcmp(operation, 'derivativetable')
    yValues = ti92NumericDerivative(fn, xValues, 1);
    result = [xValues yValues(:)];
  else
    yValues = fn(xValues);
    cumulative = zeros(count, 1);
    widths = diff(xValues);
    cumulative(2:end) = cumsum(widths .* ...
    (yValues(1:end - 1) + yValues(2:end)) / 2);
    result = [xValues yValues(:) cumulative];
  end
end
%=============================================================================
