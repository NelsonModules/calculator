%=============================================================================
function [ok, text, result, nValues, yValues] = ti92SequenceCalculate( ...
  expression, initial, first, last, operation, parameter)
  ok = false;
  text = '';
  result = [];
  nValues = [];
  yValues = [];
  [generated, message, nValues, yValues] = ...
  ti92SequenceData(expression, initial, first, last);
  if ~generated
    text = message;
    return
  end
  try
    result = ti92SequenceTransform(nValues, yValues, operation, parameter);
    text = [char(operation), ':', newline(), ti92FormatValue(result)];
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
