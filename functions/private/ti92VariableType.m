%=============================================================================
function type = ti92VariableType(info)
  className = lower(char(info.class));
  dimensions = info.size;
  count = prod(dimensions);
  if strcmp(className, 'struct') && count == 1 && isfield(info, 'name')
    try
      value = evalin('base', char(info.name));
      if ti92IsGraphDatabase(value)
        type = 'Graph DB';
        return
      end
      if ti92IsGraphPicture(value)
        type = 'Graph Pic';
        return
      end
    catch
    end
  end
  if strcmp(className, 'function_handle')
    type = 'Function';
  elseif any(strcmp(className, {'char', 'string'}))
    type = 'Text';
  elseif strcmp(className, 'struct')
    type = 'Structure';
  elseif strcmp(className, 'cell') || (count > 1 && any(dimensions == 1))
    type = 'List';
  elseif any(strcmp(className, {'double', 'single', 'int8', 'uint8', ...
      'int16', 'uint16', 'int32', 'uint32', 'int64', 'uint64', 'logical'}))
    if count == 1
      type = 'Numeric';
    else
      type = 'Matrix';
    end
  else
    type = 'Other';
  end
end
%=============================================================================
