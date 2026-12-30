%=============================================================================
function statement = ti92BasicAssignmentGuard(target)
  if ~ti92HasProgramFigure()
    statement = '';
    return
  end
  token = regexp(char(target), '^[A-Za-z][A-Za-z0-9_]*', 'match', 'once');
  if isempty(token)
    statement = '';
  else
    statement = ['calculator.System(''assertwrite'', ''', token, '''); '];
  end
end
%=============================================================================
