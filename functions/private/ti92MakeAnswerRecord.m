%=============================================================================
function record = ti92MakeAnswerRecord(value, text, resultMode)
  literal = '';
  if isnumeric(value) || islogical(value)
    literal = mat2str(value, 17);
  elseif ischar(value) || (isstring(value) && isscalar(value))
    value = char(value);
    if strcmpi(char(resultMode), 'EXACT')
      literal = ['(', char(text), ')'];
    else
      literal = ['''', strrep(value, '''', ''''''), ''''];
    end
  elseif isa(value, 'function_handle')
    literal = func2str(value);
  end
  record = struct('value', value, 'literal', literal);
end
%=============================================================================
