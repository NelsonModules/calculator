%=============================================================================
function SendChat(value)
  if nargin ~= 1
    error('calculator:SendChat:arguments', 'SendChat expects one value.');
  end
  SendCalc(value);
end
%=============================================================================
