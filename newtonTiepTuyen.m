function [r, n, bang] = newtonTiepTuyen(f, a, b, saiSo, nMax)
%NEWTONTIEPTUYEN  Phương pháp Newton (tiếp tuyến).
%   Điểm đầu chọn theo điều kiện Fourier f(x0)*f''(x0) > 0.
%   bang: mỗi dòng là [k  x(k-1)  f  f'  x(k)  |x(k)-x(k-1)|]
    if nargin < 5, nMax = 100; end
    if a >= b, error('Cần a < b.'); end
    if saiSo <= 0, error('Sai số phải lớn hơn 0.'); end

    x0 = (a + b)/2;
    for t = [a b]
        h = 1e-4*max(1, abs(t));
        dh2 = (f(t + h) - 2*f(t) + f(t - h))/h^2;
        tich = f(t)*dh2;
        if isreal(tich) && tich > 0
            x0 = t;
            break;
        end
    end

    bang = zeros(0, 6);
    for n = 1:nMax
        fx = f(x0);
        h = 1e-6*max(1, abs(x0));
        df = (f(x0 + h) - f(x0 - h))/(2*h);
        if ~isreal([fx df]) || any(~isfinite([fx df]))
            error('f(x) không xác định quanh x = %g.', x0);
        end
        if fx == 0
            x1 = x0;
        elseif df == 0
            error('Đạo hàm bằng 0 tại x = %g, không kẻ được tiếp tuyến.', x0);
        else
            x1 = x0 - fx/df;
        end
        bang(n, :) = [n x0 fx df x1 abs(x1 - x0)];
        if abs(x1 - x0) < saiSo
            r = x1;
            return;
        end
        x0 = x1;
    end
    error('Phương pháp Newton không hội tụ sau %d lần lặp.', nMax);
end
