%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92GraphPictureCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseGraphPictureCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    if strcmp(command, 'store')
      requireCount(arguments, [1 3 5], 'StoPic');
      name = ti92GraphPictureNameArgument(arguments{1});
      region = [0 0 0 0];
      if numel(arguments) >= 3
        region(1:2) = ti92GraphPictureScalarArguments(arguments, 2, 2);
      end
      if numel(arguments) == 5
        region(3:4) = ti92GraphPictureScalarArguments(arguments, 4, 2);
      end
      [state, text] = ti92StoreGraphPicture(state, name, region);
    elseif strcmp(command, 'new')
      requireCount(arguments, [2 4], 'NewPic');
      points = ti92GraphPictureArgumentValue(arguments{1}, []);
      name = ti92GraphPictureNameArgument(arguments{2});
      bounds = [];
      if numel(arguments) == 4
        bounds = ti92GraphPictureScalarArguments(arguments, 3, 2);
      end
      [state, text] = ti92NewGraphPicture(state, points, name, bounds);
    elseif strcmp(command, 'cycle')
      requireCount(arguments, 2:5, 'CyclePic');
      baseName = ti92GraphPictureNameArgument(arguments{1});
      count = ti92GraphPictureArgumentValue(arguments{2}, []);
      waitTime = optionalValue(arguments, 3, 0.5);
      cycles = optionalValue(arguments, 4, 1);
      direction = optionalValue(arguments, 5, 1);
      [state, text] = ti92CycleGraphPictures( ...
      state, baseName, count, waitTime, cycles, direction);
    else
      requireCount(arguments, [1 3], command);
      name = ti92GraphPictureNameArgument(arguments{1});
      position = [0 0];
      if numel(arguments) == 3
        position = ti92GraphPictureScalarArguments(arguments, 2, 2);
      end
      [state, text] = ti92RecallGraphPicture(state, name, command, position);
    end
    state.controls.graphPictureStatus.Text = text;
    ok = true;
  catch e
    text = e.message;
  end
end

function requireCount(arguments, allowed, name)
  if ~any(numel(arguments) == allowed)
    error('calculator:Ti:graphPictureArgumentsSReceivedInvalidNumber', '%s received an invalid number of arguments.', name);
  end
end

function value = optionalValue(arguments, index, defaultValue)
  value = defaultValue;
  if numel(arguments) >= index && ~isempty(arguments{index})
    value = ti92GraphPictureArgumentValue(arguments{index}, defaultValue);
  end
end
%=============================================================================
