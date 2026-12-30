%=============================================================================
function items = ti92UnitCategoryItems(categories)
  if nargin < 1
    [unused, categories] = ti92UnitCatalog();
  end
  items = {};
  for k = 1:numel(categories)
    if ~any(strcmp(categories{k}, items))
      items{end + 1} = categories{k};
    end
  end
end
%=============================================================================
