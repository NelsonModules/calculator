%=============================================================================
function history = ti92UnpackAnswerHistory(packed)
  history = cell(size(packed));
  for k = 1:numel(packed)
    record = packed{k};
    if isstruct(record) && isscalar(record) && ...
        isfield(record, 'value') && isfield(record, 'literal')
      history{k} = struct('value', ti92UnpackPersistableValue(record.value), ...
      'literal', char(record.literal));
    else
      history{k} = ti92UnpackPersistableValue(record);
    end
  end
end
%=============================================================================
