function v = docSo(chuoi, ten)
%DOCSO  Đọc một giá trị số, cho phép viết 1e-6, pi/2, sqrt(2).
    s = strtrim(chuoi);
    if isempty(s)
        error('Chưa nhập %s.', ten);
    end
    if ~isempty(regexp(s, '(?<![A-Za-z_])x(?![A-Za-z_])', 'once')) || any(s == '=')
        error('Giá trị %s phải là một số.', ten);
    end
    try
        f = phanTichHam(s);
        v = f(0);
    catch
        error('Giá trị %s không hợp lệ: "%s" (dùng dấu chấm cho số thập phân).', ten, s);
    end
    if ~isscalar(v) || ~isreal(v) || ~isfinite(v)
        error('Giá trị %s không phải số hữu hạn.', ten);
    end
end
