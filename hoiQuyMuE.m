function [hs, moHinh, R2, pt] = hoiQuyMuE(x, y)
%HOIQUYMUE  y = a*e^(b*x), tuyến tính hóa: ln(y) = ln(a) + b*x.
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if any(y <= 0), error('Hồi quy mũ e cần y > 0.'); end
    t = hoiQuyTuyenTinh(x, log(y));
    a = exp(t(1));
    b = t(2);
    hs = [a b];
    moHinh = @(u) a*exp(b*u);
    R2 = tinhR2(y, moHinh(x));
    pt = sprintf('y = %.6g*e^(%.6g*x)', a, b);
end
