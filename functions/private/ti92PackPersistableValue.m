%=============================================================================
function packed = ti92PackPersistableValue(value)
  if isa(value, 'function_handle')
    packed = struct('ti92StoredType', 'function_handle', ...
    'expression', func2str(value));
  elseif ti92IsPersistableValue(value)
    packed = value;
  else
    error('calculator:Ti:linkType', 'Variable type cannot be transferred.');
  end
end
%=============================================================================
