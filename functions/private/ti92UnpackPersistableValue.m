%=============================================================================
function value = ti92UnpackPersistableValue(packed)
  value = packed;
  if isstruct(packed) && isscalar(packed) && ...
      isfield(packed, 'ti92StoredType') && ...
      strcmp(packed.ti92StoredType, 'function_handle') && ...
      isfield(packed, 'expression')
    value = str2func(packed.expression);
  end
end
%=============================================================================
