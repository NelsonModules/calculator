%=============================================================================
function data = ti92ReadDataFile(filename)
  data = readmatrix(char(filename));
  if isempty(data) || ndims(data) > 2
    error('calculator:Ti:dataFileDataFileContainNonempty', 'The data file must contain a nonempty matrix.');
  end
end
%=============================================================================
