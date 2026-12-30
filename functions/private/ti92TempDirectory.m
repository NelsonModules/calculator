%=============================================================================
% Folder for the calculator scratch files, outside the toolbox installation.
%=============================================================================
function folder = ti92TempDirectory()
  folder = fullfile(tempdir(), 'nelson-calculator');
  if ~isfolder(folder)
    mkdir(folder);
  end
end
%=============================================================================
