%=============================================================================
function state = ti92NewBasicMenuState()
  state.kind = '';
  state.groups = struct('title', {}, 'label', {}, 'items', {}, 'labels', {});
  state.current = 0;
  state.definitions = ti92DefaultCustomMenu();
  state.enabled = false;
  state.queuedSelection = [];
end
%=============================================================================
