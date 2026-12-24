function I = tichPhanHinhThang(x, y)
%TICHPHANHINHTHANG  Công thức hình thang (cho phép x không cách đều).
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if numel(x) < 2, error('Cần ít nhất 2 điểm.'); end
    I = sum(diff(x).*(y(1:end-1) + y(2:end)))/2;
end
