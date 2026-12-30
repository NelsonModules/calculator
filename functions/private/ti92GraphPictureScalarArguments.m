%=============================================================================
function values = ti92GraphPictureScalarArguments(arguments, first, count)
  values = zeros(1, count);
  for k = 1:count
    value = ti92GraphPictureArgumentValue(arguments{first + k - 1}, []);
    if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
      error('calculator:Ti:graphPictureArgumentsGraphPictureCoordinateArguments', 'Graph picture coordinate arguments must be finite numeric scalars.');
    end
    values(k) = double(value);
  end
end
%=============================================================================
