%=============================================================================
function code = ti92BasicOrd(value)
  if ischar(value) && isrow(value)
    code = ti92FirstCharacterCode(value);
  elseif isstring(value)
    code = zeros(size(value));
    for k = 1:numel(value)
      code(k) = ti92FirstCharacterCode(char(value(k)));
    end
  elseif iscell(value)
    code = zeros(size(value));
    for k = 1:numel(value)
      code(k) = ti92FirstCharacterCode(value{k});
    end
  else
    error('calculator:Ti:textValueOrdRequiresStringList', 'ord requires a string or list of strings.');
  end
end

function code = ti92FirstCharacterCode(value)
  if isstring(value) && isscalar(value)
    value = char(value);
  end
  if ~ischar(value) || isempty(value) || ~isrow(value)
    error('calculator:Ti:textValueOrdRequiresNonemptyScalar', 'ord requires nonempty scalar strings.');
  end
  code = double(value(1));
end
%=============================================================================
