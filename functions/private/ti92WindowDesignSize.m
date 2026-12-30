%=============================================================================
function size = ti92WindowDesignSize(state)
  size = state.layout.DesignSize;
  if ~isfield(state, 'splitOpen') || ~state.splitOpen
    return
  end
  if strcmp(state.splitMode, 'LEFT-RIGHT')
    size = [1420 700];
  else
    size = [1050 1040];
  end
end
%=============================================================================
