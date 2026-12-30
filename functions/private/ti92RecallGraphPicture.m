%=============================================================================
function [state, message] = ti92RecallGraphPicture(state, name, mode, position)
  if nargin < 4
    position = [0 0];
  end
  name = strtrim(char(name));
  if ~isvarname(name) || evalin('base', ['exist(''', name, ''', ''var'')']) ~= 1
    error('calculator:Ti:graphPictureMissing', 'Graph picture not found: %s.', name);
  end
  picture = evalin('base', name);
  if ~ti92IsGraphPicture(picture)
    error('calculator:Ti:graphPictureFormat', 'Variable is not a graph picture: %s.', name);
  end
  position = ti92GraphPictureRegion(position, 2);
  mode = upper(strtrim(char(mode)));
  [state, current] = ti92GraphPictureCanvas(state, picture.image, position);
  image = ti92ComposeGraphPictures(current, picture.image, mode, position);
  state = ti92DisplayGraphPicture(state, image);
  state.controls.graphPictureName.Value = name;
  state.controls.graphPictureMode.Value = ti92GraphPictureModeName(mode);
  state.controls.graphPicturePosition.Value = mat2str(position);
  state.controls.graphPicturePreview.Icon = ti92GraphPictureIcon(image);
  state.graphPictureImage = image;
  message = [ti92GraphPictureModeName(mode), ' graph picture ', name, '.'];
end

function [state, image] = ti92GraphPictureCanvas(state, stored, position)
  fig = ancestor(state.controls.graphPicturePreview, 'figure');
  if ~isfield(state.controls, 'graphImageControl') || ...
      ~isgraphics(state.controls.graphImageControl)
    [state, unused] = ti92EnsurePlotAxes(fig, state, 'graph');
  end
  image = state.controls.graphImageControl.CData;
  storedSize = size(stored);
  required = [position(1) + storedSize(1), position(2) + storedSize(2)];
  currentSize = size(image);
  target = max(currentSize(1:2), required);
  if any(currentSize(1:2) < target)
    expanded = uint8(255 * ones(target(1), target(2), 3));
    converted = ti92GraphPictureBytes(image);
    expanded(1:currentSize(1), 1:currentSize(2), :) = converted;
    image = expanded;
  end
end

function state = ti92DisplayGraphPicture(state, image)
  position = state.controls.graphImageControl.Position;
  state.controls.graphImageControl.CData = imresize(image, ...
  [round(position(4)) round(position(3))]);
  drawnow();
end

function name = ti92GraphPictureModeName(mode)
  if strcmp(mode, 'REPLACE')
    name = 'Replace';
  else
    name = mode;
  end
end
%=============================================================================
