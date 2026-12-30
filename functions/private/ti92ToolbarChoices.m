%=============================================================================
function [items, labels] = ti92ToolbarChoices(groups)
  items = {};
  labels = {};
  for k = 1:numel(groups)
    if isempty(groups(k).items)
      if isempty(groups(k).label)
        error('calculator:Ti:toolbarLabelToolbarTitleWithoutItems', 'A Toolbar Title without items requires a label.');
      end
      items{end + 1} = groups(k).title;
      labels{end + 1} = groups(k).label;
    else
      for j = 1:numel(groups(k).items)
        if isempty(groups(k).labels{j})
          error('calculator:Ti:toolbarLabelEveryToolbarItemRequires', 'Every Toolbar Item requires a label.');
        end
        items{end + 1} = [groups(k).title, ': ', groups(k).items{j}];
        labels{end + 1} = groups(k).labels{j};
      end
    end
  end
  if isempty(items)
    error('calculator:Ti:toolbarEmpty', 'Toolbar must contain a selectable item.');
  end
end
%=============================================================================
