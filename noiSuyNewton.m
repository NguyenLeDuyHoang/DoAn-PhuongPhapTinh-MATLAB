function [p, c, bangTiHieu, v] = noiSuyNewton(x, y, xq)
%NOISUYNEWTON  Đa thức nội suy Newton (tỉ hiệu).
%   p: hệ số đa thức từ bậc cao xuống thấp, c: hệ số dạng Newton,
%   v: giá trị đa thức tại xq.
    x = x(:).';
    y = y(:).';
    n = numel(x);
    if n ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if n < 2, error('Cần ít nhất 2 điểm.'); end
    if numel(unique(x)) ~= n, error('Các giá trị x không được trùng nhau.'); end

    bangTiHieu = zeros(n);
    bangTiHieu(:, 1) = y.';
    for j = 2:n
        for i = 1:n-j+1
            bangTiHieu(i, j) = (bangTiHieu(i+1, j-1) - bangTiHieu(i, j-1))/(x(i+j-1) - x(i));
        end
    end
    c = bangTiHieu(1, :);

    p = c(n);
    for k = n-1:-1:1
        p = conv(p, [1 -x(k)]);
        p(end) = p(end) + c(k);
    end

    v = [];
    if nargin > 2
        v = c(n)*ones(size(xq));
        for k = n-1:-1:1
            v = v.*(xq - x(k)) + c(k);
        end
    end
end
