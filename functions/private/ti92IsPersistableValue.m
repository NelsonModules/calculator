%=============================================================================
function result = ti92IsPersistableValue(value)
  if isnumeric(value) || islogical(value) || ischar(value) || isstring(value)
    result = true;
  elseif iscell(value)
    result = true;
    for k = 1:numel(value)
      result = result && ti92IsPersistableValue(value{k});
    end
  elseif isstruct(value)
    result = true;
    names = fieldnames(value);
    for element = 1:numel(value)
      for k = 1:numel(names)
        result = result && ti92IsPersistableValue(value(element).(names{k}));
      end
    end
  else
    result = false;
  end
end
%=============================================================================
