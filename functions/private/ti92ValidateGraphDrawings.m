%=============================================================================
function result = ti92ValidateGraphDrawings(value)
  result = struct('type', {}, 'primary', {}, 'secondary', {}, ...
  'color', {}, 'style', {}, 'mode', {});
  if isempty(value)
    return
  end
  required = {'type', 'primary', 'secondary', 'color', 'style'};
  if ~isstruct(value) || ~all(isfield(value, required))
    error('calculator:Ti:graphDrawingData', 'Invalid graph drawing data.');
  end
  for k = 1:numel(value)
    mode = 1;
    if isfield(value, 'mode')
      mode = value(k).mode;
    end
    result(k) = ti92CreateGraphDrawing(value(k).type, value(k).primary, ...
    value(k).secondary, value(k).color, value(k).style, mode);
  end
end
%=============================================================================
