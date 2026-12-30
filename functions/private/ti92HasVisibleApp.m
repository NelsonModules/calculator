%=============================================================================
function tf = ti92HasVisibleApp()
  tf = false;
  if isempty(which('nfilename'))
    figures = findall(0, 'Tag', 'ti92App');
  else
    figures = findall('Tag', 'ti92App');
  end
  for k = 1:numel(figures)
    if isgraphics(figures(k)) && strcmpi(char(figures(k).Visible), 'on')
      tf = true;
      return
    end
  end
end
%=============================================================================
