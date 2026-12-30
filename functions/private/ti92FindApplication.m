%=============================================================================
function application = ti92FindApplication(state, value)
  applications = ti92ApplicationRegistry(state);
  index = [];
  if ischar(value) || (isstring(value) && isscalar(value))
    index = find(strcmp({applications.Name}, char(value)), 1);
  else
    for k = 1:numel(applications)
      if isequal(applications(k).Page, value)
        index = k;
        break
      end
    end
  end
  if isempty(index)
    error('calculator:Ti:splitApplication', 'Unknown split-screen application.');
  end
  application = applications(index);
end
%=============================================================================
