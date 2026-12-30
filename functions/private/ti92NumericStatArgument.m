%=============================================================================
function value = ti92NumericStatArgument(text, label)
  value = ti92DataArgumentValue(text);
  if ~isnumeric(value) || ~isreal(value) || ~isvector(value) || isempty(value)
    error('calculator:Ti:statisticsDataSNonemptyRealVector', '%s must be a nonempty real vector.', label);
  end
end
%=============================================================================
