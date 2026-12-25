function [hs, moHinh, R2, pt] = hoiQuyTuyenTinh(x, y)
%HOIQUYTUYENTINH  Bình phương tối thiểu cho y = a + b*x, hs = [a b].
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if numel(unique(x)) < 2, error('Cần ít nhất 2 giá trị x khác nhau.'); end
    xtb = mean(x);
    ytb = mean(y);
    b = sum((x - xtb).*(y - ytb))/sum((x - xtb).^2);
    a = ytb - b*xtb;
    hs = [a b];
    moHinh = @(t) a + b*t;
    R2 = tinhR2(y, moHinh(x));
    if b < 0, dau = '-'; else, dau = '+'; end
    pt = sprintf('y = %.6g %s %.6g*x', a, dau, abs(b));
end
