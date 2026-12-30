%=============================================================================
function text = ti92HistoryText(history)
  text = char(history{end});
  maxCharacters = 66;
  if length(text) > maxCharacters
    text = [text(1:maxCharacters - 3), '...'];
  end
end
%=============================================================================
