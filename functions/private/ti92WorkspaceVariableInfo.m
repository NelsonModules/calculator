%=============================================================================
function info = ti92WorkspaceVariableInfo()
  try
    info = evalin('base', 'whos');
    names = {info.name};
    keep = ~startsWith(names, 'ti92__') & ~strcmp(names, 'errornum');
    info = info(keep);
  catch
    info = struct('name', {}, 'size', {}, 'bytes', {}, 'class', {});
  end
end
%=============================================================================
