function v = docDaySo(chuoi, ten)
%DOCDAYSO  Đọc dãy số "1 2 3", "1, 2, 3" hoặc "[1; 2; 3]".
    s = regexprep(strtrim(chuoi), '[\[\]]', '');
    phan = regexp(s, '[\s,;]+', 'split');
    phan = phan(~cellfun(@isempty, phan));
    if isempty(phan)
        error('Chưa nhập dữ liệu %s.', ten);
    end
    v = str2double(phan);
    if any(~isfinite(v)) || ~isreal(v)
        error('Dữ liệu %s có phần tử không phải là số (dùng dấu chấm cho số thập phân).', ten);
    end
    v = v(:).';
end
