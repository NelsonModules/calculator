%=============================================================================
function data = ti92CustomMenuData(definitions)
  data = cell(8, 3);
  for k = 1:8
    data{k, 1} = ['F', num2str(k)];
    data{k, 2} = definitions(k).title;
    data{k, 3} = strjoin(definitions(k).items, ';');
  end
end
%=============================================================================
