%=============================================================================
function text = ti92NativeCatalogDescription(value)
  value = lower(strtrim(char(value)));
  if startsWith(value, 'stddev(')
    text = 'Return the sample standard deviation with optional frequencies.';
  elseif startsWith(value, 'variance(')
    text = 'Return the sample variance with optional frequencies.';
  elseif any(startsWith(value, ...
      {'int(', 'intdiv(', 'ipart(', 'fpart(', 'ncr(', 'npr('}))
    text = 'Evaluate a calculator-style integer or combinatorial operation.';
  elseif any(startsWith(value, {'rand(', 'randnorm(', 'randpoly(', 'randmat('}))
    text = 'Generate calculator-style random values or expressions.';
  elseif any(startsWith(value, ...
      {'identity(', 'augment(', 'newmat(', 'mat4list(', 'coldim(', ...
      'rowdim(', 'colnorm(', 'rownorm(', 'mrow(', 'mrowadd(', ...
      'rowadd(', 'rowswap(', 'submat(', 'unitv(', 'crossp(', 'dotp('}))
    text = 'Evaluate a calculator-style matrix or vector operation.';
  elseif startsWith(value, 'ceiling(')
    text = 'Return the least integer greater than or equal to each value.';
  elseif startsWith(value, 'deltalist(')
    text = 'Return differences between consecutive list elements.';
  elseif startsWith(value, 'cumsum(')
    text = 'Return the cumulative sums of a list or matrix.';
  elseif startsWith(value, 'diag(') || startsWith(value, 'dim(') || ...
      startsWith(value, 'ref(') || startsWith(value, 'polyeval(')
    text = 'Evaluate a calculator-style matrix, dimension, or polynomial operation.';
  elseif startsWith(value, 'expr(') || startsWith(value, 'format(')
    text = 'Evaluate text as an expression or format a value as text.';
  elseif startsWith(value, 'mid(') || startsWith(value, 'instring(') || ...
      startsWith(value, 'ord(') || startsWith(value, 'rotate(')
    text = 'Slice, search, encode, or rotate text and list values.';
  elseif startsWith(value, 'fill ')
    text = 'Fill every element of a program list or matrix with one value.';
  elseif startsWith(value, 'sorta ') || startsWith(value, 'sortd ')
    text = 'Sort vectors together using the order of the first vector.';
  elseif startsWith(value, 'randseed ')
    text = 'Set the random-number seed for reproducible calculations.';
  elseif strcmp(value, 'exit') || strcmp(value, 'cycle')
    text = 'Control the current loop in a calculator program.';
  else
    text = '';
  end
end
%=============================================================================
