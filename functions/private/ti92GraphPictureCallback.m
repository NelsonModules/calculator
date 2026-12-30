%=============================================================================
function ti92GraphPictureCallback(source, event, action)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  if strcmp(action, 'cycle') && state.graphPictureCycling
    state.graphPictureCycleStop = true;
    state.controls.graphPictureStatus.Text = 'Stopping graph picture cycle...';
    fig.UserData = state;
    return
  end
  try
    name = state.controls.graphPictureName.Value;
    if strcmp(action, 'store')
      region = ti92GraphPictureRegion( ...
      state.controls.graphPictureCrop.Value, 4, true);
      [state, message] = ti92StoreGraphPicture(state, name, region);
    elseif strcmp(action, 'recall')
      position = ti92GraphPictureRegion( ...
      state.controls.graphPicturePosition.Value, 2);
      [state, message] = ti92RecallGraphPicture( ...
      state, name, state.controls.graphPictureMode.Value, position);
    elseif strcmp(action, 'cycle')
      direction = 1;
      if strcmp(state.controls.graphPictureCycleDirection.Value, 'Bounce')
        direction = -1;
      end
      baseName = ti92GraphPictureBaseName(name, true);
      [state, message] = ti92CycleGraphPictures(state, baseName, ...
      state.controls.graphPictureCycleCount.Value, ...
      state.controls.graphPictureDelay.Value, ...
      state.controls.graphPictureCycleLoops.Value, direction);
    elseif strcmp(action, 'delete')
      [state, message] = ti92DeleteGraphPicture(state, name);
    else
      state = ti92RefreshGraphPictureList(state);
      message = 'Graph picture list refreshed.';
    end
    state.controls.graphPictureStatus.Text = message;
    state.controls.status.Text = ti92StatusText(state, 'PIC');
  catch e
    state.controls.graphPictureStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
