%=============================================================================
function values = ti92GraphDrawingScalars(arguments, first, count)
  values = zeros(1, count);
  for k = 1:count
    value = ti92GraphDrawingArgumentValue(arguments{first + k - 1});
    if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
      error('calculator:Ti:graphDrawingArgumentsDrawingCoordinatesFiniteNumeric', 'Drawing coordinates must be finite numeric scalars.');
    end
    values(k) = double(value);
  end
end
%=============================================================================
