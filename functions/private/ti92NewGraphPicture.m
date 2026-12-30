%=============================================================================
function [state, message] = ti92NewGraphPicture(state, points, name, bounds)
  name = strtrim(char(name));
  if ~isvarname(name)
    error('calculator:Ti:graphPictureName', 'Graph picture name must be a valid variable name.');
  end
  points = double(points);
  if isempty(points) || size(points, 2) ~= 2 || any(~isfinite(points(:))) || ...
      any(points(:) < 0) || any(points(:) ~= fix(points(:)))
    error('calculator:Ti:graphPicturePixelsNewpicRequiresNBy', 'NewPic requires an n-by-2 matrix of nonnegative integer [row column] pixels.');
  end
  maximum = max(points, [], 1);
  if nargin >= 4 && ~isempty(bounds)
    bounds = ti92GraphPictureRegion(bounds, 2);
    maximum = bounds;
    if any(points(:, 1) > maximum(1)) || any(points(:, 2) > maximum(2))
      error('calculator:Ti:graphPicturePixelsNewpicPixelsFitWithin', 'NewPic pixels must fit within maxRow and maxCol.');
    end
  end
  [allowed, detail] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  if ~allowed
    error('calculator:Ti:graphPictureWrite', detail);
  end
  image = ti92BlankGraphPicture(maximum + 1);
  for k = 1:size(points, 1)
    image(points(k, 1) + 1, points(k, 2) + 1, :) = 12;
  end
  picture = struct('calculatorType', 'GraphPicture', ...
  'version', 1, 'image', image);
  assignin('base', name, picture);
  state.controls.graphPictureName.Value = name;
  state.controls.graphPicturePreview.Icon = ti92GraphPictureIcon(image);
  message = ['Created graph picture ', name, '.'];
  state = ti92RefreshVariableControls(state, name, message);
  state = ti92RefreshGraphPictureList(state);
end

function image = ti92BlankGraphPicture(sizeValue)
  image = zeros(sizeValue(1), sizeValue(2), 3, 'uint8');
  image(:, :, 1) = 181;
  image(:, :, 2) = 199;
  image(:, :, 3) = 161;
end
%=============================================================================
