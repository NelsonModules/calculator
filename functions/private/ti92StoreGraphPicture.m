%=============================================================================
function [state, message] = ti92StoreGraphPicture(state, name, region)
  if nargin < 3
    region = [0 0 0 0];
  end
  name = strtrim(char(name));
  if ~isvarname(name)
    error('calculator:Ti:graphPictureName', 'Graph picture name must be a valid variable name.');
  end
  [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  if ~allowed
    error('calculator:Ti:graphPictureWrite', message);
  end
  picture = ti92CaptureGraphPicture(state, region);
  assignin('base', name, picture);
  state.controls.graphPictureName.Value = name;
  state.controls.graphPicturePreview.Icon = ti92GraphPictureIcon(picture.image);
  message = ['Stored graph picture ', name, '.'];
  state = ti92RefreshVariableControls(state, name, message);
  state = ti92RefreshGraphPictureList(state);
end
%=============================================================================
