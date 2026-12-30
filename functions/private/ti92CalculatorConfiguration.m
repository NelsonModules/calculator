%=============================================================================
function configuration = ti92CalculatorConfiguration(state)
  screen = get(0, 'ScreenSize');
  configuration = {'Product Name', 'TI-92 Nelson'; ...
    'Version', ti92CalculatorVersion(); ...
    'Product ID', 'NELSON-TI92'; ...
    'Screen Width', 240; 'Screen Height', 120; ...
    'Window Width', 240; 'Window Height', 91; ...
    'Host Width', screen(3); 'Host Height', screen(4); ...
    'Current Folder', state.currentFolder};
end

function version = ti92CalculatorVersion()
  version = 'unknown';
  root = fileparts(fileparts(fileparts(mfilename('fullpath'))));
  try
    manifest = jsondecode(fileread(fullfile(root, 'module.json')));
    version = manifest.version;
  catch
  end
end
%=============================================================================
