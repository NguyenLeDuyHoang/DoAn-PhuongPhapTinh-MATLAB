function [r, n, bang, ghiChu] = lapDon(f, a, b, saiSo, phi, nMax)
%LAPDON  Phương pháp lặp đơn x(k) = phi(x(k-1)).
%   Nếu phi = [] thì tự chọn phi(x) = x - f(x)/M, M là f'(x) có trị tuyệt đối lớn nhất.
%   bang: mỗi dòng là [k  x(k-1)  x(k)  f(x(k))  |x(k)-x(k-1)|]
    if nargin < 5, phi = []; end
    if nargin < 6, nMax = 1000; end
    if a >= b, error('Cần a < b.'); end
    if saiSo <= 0, error('Sai số phải lớn hơn 0.'); end

    X = linspace(a, b, 1003);
    X = X(2:end-1);
    ghiChu = {};
    if isempty(phi)
        d = daoHamSo(f, X);
        if ~isreal(d) || any(~isfinite(d))
            error('f(x) không khả vi trên [a, b].');
        end
        if min(d) < 0 && max(d) > 0
            error('f''(x) đổi dấu trên [a, b]. Hãy thu hẹp khoảng hoặc tự nhập phi(x).');
        end
        [~, k] = max(abs(d));
        M = d(k);
        if M == 0, error('f(x) là hằng số trên [a, b].'); end
        phi = @(t) t - f(t)./M;
        q = max(abs(1 - d./M));
        ghiChu{end+1} = sprintf('Tự chọn phi(x) = x - f(x)/M, với M = %.6g', M);
    else
        d = daoHamSo(phi, X);
        if ~isreal(d) || any(~isfinite(d))
            q = Inf;
        else
            q = max(abs(d));
        end
    end
    ghiChu{end+1} = sprintf('Hệ số co q = max|phi''(x)| trên [a, b] = %.4g', q);
    heSo = 1;
    if q < 1
        heSo = max(1, q/(1 - q));
    else
        ghiChu{end+1} = 'Cảnh báo: q >= 1, phép lặp có thể không hội tụ.';
    end

    x0 = (a + b)/2;
    bang = zeros(0, 5);
    for n = 1:nMax
        x1 = phi(x0);
        if ~isreal(x1) || ~isfinite(x1) || abs(x1) > 1e12
            error('Phép lặp phân kỳ. Hãy đổi phi(x) hoặc khoảng [a, b].');
        end
        buoc = abs(x1 - x0);
        bang(n, :) = [n x0 x1 f(x1) buoc];
        if heSo*buoc < saiSo
            r = x1;
            if abs(f(r)) > 1e-2*max(abs(f([a b])))
                ghiChu{end+1} = sprintf('Cảnh báo: f(r) = %.3g chưa gần 0, kiểm tra lại phi(x).', f(r));
            end
            if r < a || r > b
                ghiChu{end+1} = 'Lưu ý: nghiệm tìm được nằm ngoài [a, b].';
            end
            return;
        end
        x0 = x1;
    end
    error('Phương pháp lặp không hội tụ sau %d lần lặp.', nMax);
end

function d = daoHamSo(g, x)
    h = 1e-6*max(1, abs(x));
    d = (g(x + h) - g(x - h))./(2*h);
end
