function [hs, moHinh, R2, pt] = hoiQuyHamMu(x, y)
%HOIQUYHAMMU  y = a*b^x, tuyến tính hóa: ln(y) = ln(a) + x*ln(b).
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if any(y <= 0), error('Hồi quy hàm mũ cần y > 0.'); end
    t = hoiQuyTuyenTinh(x, log(y));
    a = exp(t(1));
    b = exp(t(2));
    hs = [a b];
    moHinh = @(u) a*b.^u;
    R2 = tinhR2(y, moHinh(x));
    pt = sprintf('y = %.6g*(%.6g)^x', a, b);
end
