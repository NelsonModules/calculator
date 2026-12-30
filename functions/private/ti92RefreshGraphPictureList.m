%=============================================================================
function state = ti92RefreshGraphPictureList(state)
  names = evalin('base', 'who');
  pictures = {};
  for k = 1:numel(names)
    try
      if ti92IsGraphPicture(evalin('base', names{k}))
        pictures{end + 1} = names{k};
      end
    catch
    end
  end
  selected = char(state.controls.graphPictureName.Value);
  if isempty(pictures)
    state.controls.graphPictureList.Items = {'No pictures'};
    state.controls.graphPictureList.Value = 'No pictures';
    return
  end
  pictures = sort(pictures);
  state.controls.graphPictureList.Items = pictures;
  if ~any(strcmp(pictures, selected))
    selected = pictures{1};
  end
  state.controls.graphPictureList.Value = selected;
  state.controls.graphPictureName.Value = selected;
  picture = evalin('base', selected);
  state.controls.graphPicturePreview.Icon = ti92GraphPictureIcon(picture.image);
end
%=============================================================================
