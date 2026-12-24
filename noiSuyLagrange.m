function [p, v] = noiSuyLagrange(x, y, xq)
%NOISUYLAGRANGE  Đa thức nội suy Lagrange.
%   p: hệ số đa thức từ bậc cao xuống thấp, v: giá trị đa thức tại xq.
    x = x(:).';
    y = y(:).';
    n = numel(x);
    if n ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if n < 2, error('Cần ít nhất 2 điểm.'); end
    if numel(unique(x)) ~= n, error('Các giá trị x không được trùng nhau.'); end

    if nargin < 3, xq = []; end
    p = zeros(1, n);
    v = zeros(size(xq));
    for i = 1:n
        Li = 1;
        Lq = ones(size(xq));
        for j = [1:i-1, i+1:n]
            Li = conv(Li, [1 -x(j)])/(x(i) - x(j));
            Lq = Lq.*(xq - x(j))/(x(i) - x(j));
        end
        p = p + y(i)*Li;
        v = v + y(i)*Lq;
    end
end
