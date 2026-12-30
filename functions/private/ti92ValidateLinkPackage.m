%=============================================================================
function ti92ValidateLinkPackage(package)
  required = {'format', 'version', 'kind', 'variables', 'folders', 'session'};
  if ~isstruct(package) || ~isscalar(package) || ...
      ~all(isfield(package, required)) || ...
      ~strcmp(char(package.format), 'N92-LINK') || package.version ~= 1
    error('calculator:Ti:linkFormatInvalidLinkPackageFile', 'Invalid link package file.');
  end
  if ~any(strcmp(char(package.kind), {'selection', 'backup'})) || ...
      ~isstruct(package.variables) || ~iscell(package.folders)
    error('calculator:Ti:linkFormatInvalidLinkPackageContents', 'Invalid link package contents.');
  end
  itemFields = {'name', 'folder', 'locked', 'archived', 'value'};
  for k = 1:numel(package.variables)
    item = package.variables(k);
    if ~all(isfield(item, itemFields)) || ~isvarname(char(item.name))
      error('calculator:Ti:linkFormatInvalidVariableEntryLink', 'Invalid variable entry in link package.');
    end
  end
  if strcmp(char(package.kind), 'backup') && ...
      (~isstruct(package.session) || ~isfield(package.session, 'version'))
    error('calculator:Ti:linkFormatBackupPackageDoesNot', 'Backup package does not contain a session.');
  end
end
%=============================================================================
