%=============================================================================
function text = ti92CatalogDetailDescription(value)
  text = ti92ConstantCatalogDescription(value);
  if isempty(text)
    text = ti92ComplexCatalogDescription(value);
  end
  if isempty(text)
    text = ti92NativeCatalogDescription(value);
  end
end
%=============================================================================
