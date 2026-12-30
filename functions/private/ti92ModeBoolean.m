%=============================================================================
function enabled = ti92ModeBoolean(requested, name)
  if ~any(strcmp(requested, {'on', 'off'}))
    error('calculator:Ti:setModeSOff', '%s must be On or Off.', name);
  end
  enabled = strcmp(requested, 'on');
end
%=============================================================================
