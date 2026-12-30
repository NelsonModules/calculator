%=============================================================================
function state = ti92EnterSubprogram()
  state.exists = evalin('base', ...
  'exist(''ti92__subprogramDepth'', ''var'')') ~= 0;
  if state.exists
    state.value = evalin('base', 'ti92__subprogramDepth');
  else
    state.value = 0;
  end
  assignin('base', 'ti92__subprogramDepth', state.value + 1);
end
%=============================================================================
