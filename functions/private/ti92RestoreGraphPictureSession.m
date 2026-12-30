%=============================================================================
function state = ti92RestoreGraphPictureSession(state, session)
  if isfield(session, 'graphPicture')
    picture = session.graphPicture;
    if isfield(picture, 'name')
      state.controls.graphPictureName.Value = picture.name;
    end
    if isfield(picture, 'mode') && ...
        any(strcmp(state.controls.graphPictureMode.Items, picture.mode))
      state.controls.graphPictureMode.Value = picture.mode;
    end
    state = restoreValue(state, picture, 'crop', 'graphPictureCrop');
    state = restoreValue(state, picture, 'position', 'graphPicturePosition');
    state = restoreValue(state, picture, 'count', 'graphPictureCycleCount');
    state = restoreValue(state, picture, 'wait', 'graphPictureDelay');
    state = restoreValue(state, picture, 'cycles', 'graphPictureCycleLoops');
    state = restoreValue(state, picture, 'direction', 'graphPictureCycleDirection');
  else
    state.controls.graphPictureName.Value = 'pic1';
    state.controls.graphPictureMode.Value = 'OR';
  end
end

function state = restoreValue(state, values, field, control)
  if isfield(values, field)
    state.controls.(control).Value = values.(field);
  end
end
%=============================================================================
