%=============================================================================
function state = ti92RestoreLinkPackage(state, package)
  ti92ValidateLinkPackage(package);
  if ~strcmp(char(package.kind), 'backup')
    error('calculator:Ti:linkKindSelectedFileNotBackup', 'Selected file is not a backup package.');
  end
  state = ti92ApplySession(state, package.session);
end
%=============================================================================
