%=============================================================================
function SendCalc(value)
  if nargin ~= 1
    error('calculator:SendCalc:arguments', 'SendCalc expects one value.');
  end
  item = struct('name', 'value', 'folder', 'main', ...
  'locked', false, 'archived', false, ...
  'value', ti92PackPersistableValue(value));
  package = struct('format', 'N92-LINK', 'version', 1, ...
  'kind', 'selection', 'created', now(), 'variables', item, ...
  'folders', {{'main'}}, 'session', []);
  ti92WriteLinkFile(ti92LinkPortFile(), package);
end
%=============================================================================
