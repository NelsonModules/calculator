%=============================================================================
function items = ti92GeometryObjectItems(objects)
  if isempty(objects)
    items = {'No constructions'};
    return
  end
  items = cell(1, numel(objects));
  for k = 1:numel(objects)
    items{k} = [num2str(k), ': ', objects(k).type];
  end
end
%=============================================================================
