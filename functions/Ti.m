%=============================================================================
% TI-92 inspired calculator app.
%=============================================================================
function fig = Ti(varargin)
  tiRoot = fileparts(mfilename('fullpath'));
  privateRoot = [tiRoot, '/private'];
  if ~isempty(which('nfilename')) && ~contains(path(), privateRoot)
    addpath(privateRoot);
  end
  opts = ti92ParseOptions(varargin{:});
  fig = ti92CreateApp(opts);
end
%=============================================================================
