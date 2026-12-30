%=============================================================================
function state = ti92ConfigureApplicationTabs(state)
  labels = {'Home', 'Mode', 'Graph', '2 Graph', 'Draw', 'Pictures', '3D', ...
    'Adv Graph', 'Algebra', 'Calculus', 'Matrix', 'Lists', 'Vectors', ...
    'Poly', 'Conics', 'Sequences', 'Transforms', 'ODE', 'Programs', ...
    'Catalog', 'Table', 'Statistics', 'Data', 'Solver', 'Bases', 'Units', ...
    'Memory', 'Variables', 'Geometry', 'Numbers', 'Finance', 'Cash Flow', ...
    'Probability', 'Text', 'Custom', 'Link', 'Apps'};
  applications = ti92ApplicationRegistry(state);
  inactiveColor = ti92ApplicationTabInactiveColor();
  if numel(labels) ~= numel(applications)
    error('calculator:Ti:applicationTabs', 'Application tab labels do not match the application registry.');
  end
  for k = 1:numel(applications)
    page = applications(k).Page;
    page.Title = labels{k};
    page.ForegroundColor = inactiveColor;
    page.BackgroundColor = [0.97 0.97 0.95];
  end
  state.controls.tabs.SelectionChangedFcn = @ti92ApplicationTabContrastChanged;
  ti92UpdateApplicationTabContrast(state.controls.tabs);
end
%=============================================================================
