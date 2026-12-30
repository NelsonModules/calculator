%=============================================================================
function mode = ti92BaseModeName(requested)
  requested = lower(strtrim(char(requested)));
  names = {'dec', 'decimal', 'hex', 'hexadecimal', 'bin', 'binary'};
  values = {'Dec', 'Dec', 'Hex', 'Hex', 'Bin', 'Bin'};
  index = find(strcmp(names, requested), 1);
  if isempty(index)
    error('calculator:Ti:setModeUnsupportedBaseSetting', 'Unsupported base setting.');
  end
  mode = values{index};
end
%=============================================================================
