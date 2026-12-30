%=============================================================================
function ti92SetGraphPreview(control, text)
  lines = ti92SplitLines(text);
  lines = lines(:).';
  control.Items = lines;
  control.Value = lines{1};
end
%=============================================================================
