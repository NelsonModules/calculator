%=============================================================================
function region = ti92GraphPictureRegion(value, count, allowZeroSize)
  if nargin < 3
    allowZeroSize = false;
  end
  if ischar(value) || isstring(value)
    try
      region = eval(char(value));
    catch
      error('calculator:Ti:graphPictureRegionGraphPictureCoordinatesNumeric', 'Graph picture coordinates must be a numeric vector.');
    end
  else
    region = value;
  end
  region = double(region(:).');
  if numel(region) ~= count || any(~isfinite(region)) || ...
      any(region < 0) || any(region ~= fix(region))
    error('calculator:Ti:graphPictureRegionGraphPictureCoordinatesContain', 'Graph picture coordinates must contain %s nonnegative integers.', int2str(count));
  end
  if count == 4 && ~allowZeroSize && any(region(3:4) == 0)
    error('calculator:Ti:graphPictureRegionGraphPictureWidthHeight', 'Graph picture width and height must be positive.');
  end
end
%=============================================================================
