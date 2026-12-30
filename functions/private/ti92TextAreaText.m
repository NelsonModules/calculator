%=============================================================================
function text = ti92TextAreaText(value)
  if ischar(value)
    text = value;
    return
  end
  if isstring(value)
    value = cellstr(value);
  end
  text = '';
  for k = 1:numel(value)
    if k > 1
      text = [text, sprintf('\n')];
    end
    text = [text, char(value{k})];
  end
end
%=============================================================================
