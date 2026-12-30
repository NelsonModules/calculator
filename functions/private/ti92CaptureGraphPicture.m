%=============================================================================
function picture = ti92CaptureGraphPicture(state, region)
  if nargin < 2 || isempty(region)
    region = [0 0 0 0];
  end
  if ~isfield(state.controls, 'graphImageControl') || ...
      ~isgraphics(state.controls.graphImageControl)
    error('calculator:Ti:graphPictureScreen', 'Plot a graph before storing a graph picture.');
  end
  image = state.controls.graphImageControl.CData;
  if isempty(image)
    error('calculator:Ti:graphPictureScreen', 'Plot a graph before storing a graph picture.');
  end
  region = ti92GraphPictureRegion(region, 4, true);
  imageSize = size(image);
  row = region(1);
  column = region(2);
  width = region(3);
  height = region(4);
  if row >= imageSize(1) || column >= imageSize(2)
    error('calculator:Ti:graphPictureRegionGraphPictureCropStarts', 'Graph picture crop starts outside the graph screen.');
  end
  if width == 0
    width = imageSize(2) - column;
  end
  if height == 0
    height = imageSize(1) - row;
  end
  if column + width > imageSize(2) || row + height > imageSize(1)
    error('calculator:Ti:graphPictureRegionGraphPictureCropExceeds', 'Graph picture crop exceeds the graph screen.');
  end
  image = image(row + 1:row + height, column + 1:column + width, :);
  picture = struct('calculatorType', 'GraphPicture', ...
  'version', 1, 'image', image);
end
%=============================================================================
