%=============================================================================
function ti92WriteLinkFile(filename, package)
  ti92ValidateLinkPackage(package);
  linkPackage = package;
  save(char(filename), 'linkPackage', '-mat');
end
%=============================================================================
