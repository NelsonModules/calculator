%=============================================================================
function packed = ti92PackAnswerHistory(history)
  packed = cell(size(history));
  for k = 1:numel(history)
    record = history{k};
    if isstruct(record) && isscalar(record) && isfield(record, 'value')
      try
        value = ti92PackPersistableValue(record.value);
      catch
        value = [];
      end
      packed{k} = struct('value', value, 'literal', char(record.literal));
    else
      try
        packed{k} = ti92PackPersistableValue(record);
      catch
        packed{k} = [];
      end
    end
  end
end
%=============================================================================
