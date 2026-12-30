%=============================================================================
function data = ti92DefaultGraphFunctions()
  data = cell(6, 4);
  styles = {'Line', 'Dashed', 'Points', 'Both', 'Dotted', 'Thick'};
  for k = 1:6
    data{k, 1} = false;
    data{k, 2} = ['y', num2str(k)];
    data{k, 3} = '';
    data{k, 4} = styles{k};
  end
  data{1, 1} = true;
  data{1, 3} = 'sin(x)';
  data{2, 1} = true;
  data{2, 3} = '0.25 * cos(4 * x)';
end
%=============================================================================
