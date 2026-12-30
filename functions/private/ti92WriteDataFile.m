%=============================================================================
function ti92WriteDataFile(filename, data)
  if isempty(data) || ndims(data) > 2
    error('calculator:Ti:dataFileDataNonemptyTwoDimensional', 'Data must be a nonempty two-dimensional matrix.');
  end
  writematrix(data, char(filename));
end
%=============================================================================
