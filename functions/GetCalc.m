%=============================================================================
function value = GetCalc()
  if nargin ~= 0 || nargout > 1
    error('calculator:GetCalc:arguments', 'GetCalc returns one linked value.');
  end
  filename = ti92LinkPortFile();
  if ~isfile(filename)
    error('calculator:GetCalc:empty', 'No link data is waiting.');
  end
  package = ti92ReadLinkFile(filename);
  if ~strcmp(package.kind, 'selection') || numel(package.variables) ~= 1
    error('calculator:GetCalc:package', 'Link port requires one variable.');
  end
  value = ti92UnpackPersistableValue(package.variables(1).value);
  delete(filename);
end
%=============================================================================
