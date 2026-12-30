%=============================================================================
function ti92GraphPictureSelectionChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig) || strcmp(source.Value, 'No pictures')
    return
  end
  state = fig.UserData;
  name = char(source.Value);
  try
    picture = evalin('base', name);
    if ~ti92IsGraphPicture(picture)
      error('calculator:Ti:graphPictureFormat', 'Variable is not a graph picture: %s.', name);
    end
    state.controls.graphPictureName.Value = name;
    state.controls.graphPicturePreview.Icon = ti92GraphPictureIcon(picture.image);
    state.controls.graphPictureStatus.Text = ['Selected ', name, '.'];
  catch e
    state.controls.graphPictureStatus.Text = e.message;
  end
  fig.UserData = state;
end
%=============================================================================
