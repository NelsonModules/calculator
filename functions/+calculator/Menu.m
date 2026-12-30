%=============================================================================
function output = Menu(command, varargin)
  persistent menuState
  narginchk(1, 3);
  if isempty(menuState)
    menuState = ti92NewBasicMenuState();
  end
  command = lower(char(command));
  output = [];
  switch command
    case 'reset'
      menuState = ti92NewBasicMenuState();
    case 'prepare'
      output = [];
    case 'begin'
      narginchk(2, 2);
      kind = lower(char(varargin{1}));
      if ~any(strcmp(kind, {'toolbar', 'custom'}))
        error('calculator:Ti:menuKind', 'Program menu kind must be Toolbar or Custom.');
      end
      if ~isempty(menuState.kind)
        error('calculator:Ti:menuNested', 'Program menu blocks cannot be nested.');
      end
      menuState.kind = kind;
      menuState.groups = struct( ...
      'title', {}, 'label', {}, 'items', {}, 'labels', {});
      menuState.current = 0;
    case 'title'
      if isempty(menuState.kind)
        error('calculator:Ti:menuTitleTitleRequiresOpenProgram', 'Title requires an open program menu block.');
      end
      if numel(menuState.groups) >= 8
        error('calculator:Ti:menuCount', 'A program menu supports at most eight titles.');
      end
      titleText = char(varargin{1});
      if isempty(titleText) || length(titleText) > 7
        error('calculator:Ti:menuTitleProgramMenuTitlesContain', 'Program menu titles must contain 1 to 7 characters.');
      end
      label = '';
      if numel(varargin) > 1
        label = char(varargin{2});
      end
      menuState.groups(end + 1) = struct('title', titleText, ...
      'label', label, 'items', {{}}, 'labels', {{}});
      menuState.current = numel(menuState.groups);
    case 'item'
      if isempty(menuState.kind) || menuState.current == 0
        error('calculator:Ti:menuItemItemRequiresPrecedingMenu', 'Item requires a preceding menu Title.');
      end
      itemText = char(varargin{1});
      if isempty(itemText)
        error('calculator:Ti:menuItemProgramMenuItemsCannot', 'Program menu items cannot be empty.');
      end
      label = '';
      if numel(varargin) > 1
        label = char(varargin{2});
      end
      index = menuState.current;
      menuState.groups(index).items{end + 1} = itemText;
      menuState.groups(index).labels{end + 1} = label;
    case 'finish'
      if isempty(menuState.kind)
        error('calculator:Ti:menuFinish', 'No program menu block is open.');
      end
      if strcmp(menuState.kind, 'custom')
        menuState.definitions = ti92DefaultCustomMenu();
        for k = 1:numel(menuState.groups)
          menuState.definitions(k).title = menuState.groups(k).title;
          items = menuState.groups(k).items;
          if isempty(items)
            items = {''};
          end
          menuState.definitions(k).items = items;
        end
        ti92ApplyProgramMenuToFigure(menuState.definitions, menuState.enabled);
      else
        [items, labels] = ti92ToolbarChoices(menuState.groups);
        index = ti92SelectToolbarChoice(items, menuState.queuedSelection);
        output = labels{index};
        menuState.queuedSelection = [];
      end
      menuState.kind = '';
      menuState.groups = struct( ...
      'title', {}, 'label', {}, 'items', {}, 'labels', {});
      menuState.current = 0;
    case 'enable'
      narginchk(2, 2);
      menuState.enabled = logical(varargin{1});
      ti92ApplyProgramMenuToFigure(menuState.definitions, menuState.enabled);
    case 'queue'
      narginchk(2, 2);
      menuState.queuedSelection = varargin{1};
    case 'definitions'
      output = menuState.definitions;
    case 'enabled'
      output = menuState.enabled;
    otherwise
      error('calculator:Ti:menuCommand', 'Unknown program menu command: %s', command);
  end
end
%=============================================================================
