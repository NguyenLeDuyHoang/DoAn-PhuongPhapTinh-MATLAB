function s = chuoiNewton(x, c)
%CHUOINEWTON  Viết đa thức dạng Newton: c0 + c1(x-x0) + c2(x-x0)(x-x1) + ...
    s = sprintf('%.6g', c(1));
    tich = '';
    for k = 2:numel(c)
        if x(k-1) == 0
            tich = [tich '*x'];
        elseif x(k-1) > 0
            tich = [tich sprintf('*(x - %.6g)', x(k-1))];
        else
            tich = [tich sprintf('*(x + %.6g)', -x(k-1))];
        end
        if c(k) < 0
            s = [s sprintf(' - %.6g', -c(k)) tich];
        else
            s = [s sprintf(' + %.6g', c(k)) tich];
        end
    end
end
