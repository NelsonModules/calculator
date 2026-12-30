%=============================================================================
function [state, message] = ti92DeleteGraphPicture(state, name)
  name = strtrim(char(name));
  if ~isvarname(name) || evalin('base', ['exist(''', name, ''', ''var'')']) ~= 1
    error('calculator:Ti:graphPictureMissing', 'Graph picture not found: %s.', name);
  end
  if ~ti92IsGraphPicture(evalin('base', name))
    error('calculator:Ti:graphPictureFormat', 'Variable is not a graph picture: %s.', name);
  end
  [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  if ~allowed
    error('calculator:Ti:graphPictureWrite', message);
  end
  evalin('base', ['clear(''', name, ''')']);
  state.controls.graphPictureName.Value = 'pic1';
  state.controls.graphPicturePreview.Icon = ti92GraphPicturePlaceholder();
  state.graphPictureImage = [];
  message = ['Deleted graph picture ', name, '.'];
  state = ti92RefreshVariableControls(state, '', message);
  state = ti92RefreshGraphPictureList(state);
end
%=============================================================================
