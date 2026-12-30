%=============================================================================
function items = ti92PopupItems(value)
  if isstring(value)
    items = cellstr(value(:));
  elseif iscell(value)
    items = value(:);
  elseif ischar(value)
    items = cellstr(value);
  else
    error('calculator:Ti:popupItemsPopupItemsTextValues', 'Popup items must be text values.');
  end
  if isempty(items)
    error('calculator:Ti:popupItemsPopupItemsCannotEmpty', 'Popup items cannot be empty.');
  end
  for k = 1:numel(items)
    if ~(ischar(items{k}) || (isstring(items{k}) && isscalar(items{k})))
      error('calculator:Ti:popupItemsPopupItemsTextValues', 'Popup items must be text values.');
    end
    items{k} = char(items{k});
  end
end
%=============================================================================
