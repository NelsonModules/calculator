%=============================================================================
function package = ti92ReadLinkFile(filename)
  loaded = load(char(filename), '-mat');
  if ~isfield(loaded, 'linkPackage')
    error('calculator:Ti:linkFormatFileDoesNotContain', 'File does not contain a link package.');
  end
  package = loaded.linkPackage;
  ti92ValidateLinkPackage(package);
end
%=============================================================================
