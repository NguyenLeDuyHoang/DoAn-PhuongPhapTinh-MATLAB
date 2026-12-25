function [hs, moHinh, R2, pt] = hoiQuyLogarit(x, y)
%HOIQUYLOGARIT  y = a + b*ln(x).
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if any(x <= 0), error('Hồi quy logarit cần x > 0.'); end
    hs = hoiQuyTuyenTinh(log(x), y);
    a = hs(1);
    b = hs(2);
    moHinh = @(u) a + b*log(u);
    R2 = tinhR2(y, moHinh(x));
    if b < 0, dau = '-'; else, dau = '+'; end
    pt = sprintf('y = %.6g %s %.6g*ln(x)', a, dau, abs(b));
end
