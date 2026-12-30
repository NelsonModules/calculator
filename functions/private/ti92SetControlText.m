%=============================================================================
function ti92SetControlText(control, text)
  if isempty(control) || ~isgraphics(control)
    return
  end
  if isprop(control, 'Text')
    control.Text = text;
  else
    control.String = text;
  end
end
%=============================================================================
