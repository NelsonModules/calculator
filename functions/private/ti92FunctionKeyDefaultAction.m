%=============================================================================
function action = ti92FunctionKeyDefaultAction(index)
  actions = {'HOME', 'CAS', '2D', '3D', 'MAT', 'PRG', 'CAT', 'TOOLS'};
  action = actions{index};
end
%=============================================================================
