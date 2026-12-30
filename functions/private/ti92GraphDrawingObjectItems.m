%=============================================================================
function items = ti92GraphDrawingObjectItems(objects)
  if isempty(objects)
    items = {'No drawings'};
    return
  end
  items = cell(1, numel(objects));
  for k = 1:numel(objects)
    [unused, label] = ti92CreateGraphDrawing(objects(k).type, ...
    objects(k).primary, objects(k).secondary, objects(k).color, ...
    objects(k).style, objects(k).mode);
    items{k} = [num2str(k), '. ', label];
  end
end
%=============================================================================
