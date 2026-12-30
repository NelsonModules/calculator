%=============================================================================
function value = ti92GraphDrawingTextArgument(text)
  value = strtrim(char(text));
  if length(value) >= 2
    if (value(1) == '"' && value(end) == '"') || ...
        (value(1) == '''' && value(end) == '''')
      value = value(2:end - 1);
    end
  end
  if isempty(value)
    error('calculator:Ti:graphDrawingTextTextLabelRequired', 'A text label is required.');
  end
end
%=============================================================================
