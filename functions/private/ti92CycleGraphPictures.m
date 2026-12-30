%=============================================================================
function [state, message] = ...
    ti92CycleGraphPictures(state, baseName, count, waitTime, cycles, direction)
  baseName = ti92GraphPictureBaseName(baseName, false);
  count = positiveInteger(count, 'picture count');
  waitTime = nonnegativeScalar(waitTime, 'wait time');
  cycles = positiveInteger(cycles, 'cycle count');
  direction = double(direction);
  if ~isscalar(direction) || ~any(direction == [1 -1])
    error('calculator:Ti:graphPictureCycleCyclepicDirection1Forward', 'CyclePic direction must be 1 (forward) or -1 (bounce).');
  end
  names = ti92GraphPictureSequence(baseName, count);
  ti92ValidateGraphPictureSequence(names);
  order = 1:count;
  if direction == -1 && count > 1
    order = [order count - 1:-1:2];
  end
  fig = ancestor(state.controls.graphPicturePreview, 'figure');
  state.graphPictureCycling = true;
  state.graphPictureCycleStop = false;
  state.controls.graphPictureCycleButton.Text = 'Stop';
  fig.UserData = state;
  stopped = false;
  for cycleIndex = 1:cycles
    for orderIndex = 1:numel(order)
      if isempty(fig) || ~isgraphics(fig)
        message = 'Graph picture cycle closed.';
        return
      end
      state = fig.UserData;
      if state.graphPictureCycleStop
        stopped = true;
        break
      end
      frameIndex = order(orderIndex);
      [state, unused] = ti92RecallGraphPicture( ...
      state, names{frameIndex}, 'Replace', [0 0]);
      state.controls.graphPictureStatus.Text = ...
      ['Frame ', int2str(frameIndex), '/', int2str(count), ...
      ' - cycle ', int2str(cycleIndex), '/', int2str(cycles)];
      fig.UserData = state;
      drawnow();
      if waitTime > 0
        pause(waitTime);
      end
    end
    if stopped
      break
    end
  end
  state = fig.UserData;
  state.graphPictureCycling = false;
  state.graphPictureCycleStop = false;
  state.controls.graphPictureCycleButton.Text = 'Cycle';
  if stopped
    message = 'Graph picture cycle stopped.';
  else
    message = ['Cycled ', int2str(count), ' graph pictures ', ...
    int2str(cycles), ' time(s).'];
  end
  state.controls.graphPictureStatus.Text = message;
  fig.UserData = state;
end

function value = positiveInteger(value, label)
  value = double(value);
  if ~isscalar(value) || ~isfinite(value) || value < 1 || value ~= fix(value)
    error('calculator:Ti:graphPictureCycleSPositiveInteger', '%s must be a positive integer.', label);
  end
end

function value = nonnegativeScalar(value, label)
  value = double(value);
  if ~isscalar(value) || ~isfinite(value) || value < 0
    error('calculator:Ti:graphPictureCycleSNonnegative', '%s must be nonnegative.', label);
  end
end
%=============================================================================
