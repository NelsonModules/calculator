%=============================================================================
function ti92WriteLabeledMatrixCsv(filename, headers, data)
  if ~isnumeric(data) || ndims(data) > 2 || isempty(data)
    error('calculator:Ti:csvData', 'CSV data must be a nonempty numeric matrix.');
  end
  if numel(headers) ~= size(data, 2)
    error('calculator:Ti:csvHeaders', 'The number of headers must match the columns.');
  end
  fid = fopen(char(filename), 'wt', 'n', 'UTF-8');
  if fid == -1
    error('calculator:Ti:csvExport', 'Cannot save file: %s', char(filename));
  end
  try
    fprintf(fid, '%s', strrep(char(headers{1}), ',', ' '));
    for k = 2:numel(headers)
      fprintf(fid, ',%s', strrep(char(headers{k}), ',', ' '));
    end
    fprintf(fid, '\n');
    for row = 1:size(data, 1)
      fprintf(fid, '%.17g', data(row, 1));
      fprintf(fid, ',%.17g', data(row, 2:end));
      fprintf(fid, '\n');
    end
    fclose(fid);
  catch e
    fclose(fid);
    rethrow(e);
  end
end
%=============================================================================
