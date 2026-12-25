function [hs, moHinh, R2, pt] = hoiQuyLuyThua(x, y)
%HOIQUYLUYTHUA  y = a*x^b, tuyến tính hóa: ln(y) = ln(a) + b*ln(x).
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if any(x <= 0) || any(y <= 0), error('Hồi quy lũy thừa cần x > 0 và y > 0.'); end
    t = hoiQuyTuyenTinh(log(x), log(y));
    a = exp(t(1));
    b = t(2);
    hs = [a b];
    moHinh = @(u) a*u.^b;
    R2 = tinhR2(y, moHinh(x));
    pt = sprintf('y = %.6g*x^(%.6g)', a, b);
end
