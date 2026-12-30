%=============================================================================
function statement = ti92BasicSystemStatement(line)
  escaped = strrep(char(line), '''', '''''');
  statement = ['calculator.System(''execute'', ''', escaped, ''');'];
end
%=============================================================================
