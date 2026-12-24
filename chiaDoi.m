function [r, n, bang] = chiaDoi(f, a, b, saiSo, nMax)
%CHIADOI  Tìm nghiệm f(x) = 0 trên [a, b] bằng phương pháp chia đôi.
%   bang: mỗi dòng là [k  a  b  c  f(c)  (b-a)/2]
    if nargin < 5, nMax = 200; end
    if a >= b, error('Cần a < b.'); end
    if saiSo <= 0, error('Sai số phải lớn hơn 0.'); end
    fa = f(a);
    fb = f(b);
    if ~isreal([fa fb]) || any(~isfinite([fa fb]))
        error('f(x) không xác định tại a hoặc b.');
    end
    bang = zeros(0, 6);
    n = 0;
    if fa == 0, r = a; return; end
    if fb == 0, r = b; return; end
    if fa*fb > 0
        error('f(a) và f(b) cùng dấu: [a, b] không phải khoảng phân ly nghiệm.');
    end
    gioiHan = max(abs([fa fb]));
    for n = 1:nMax
        c = (a + b)/2;
        fc = f(c);
        if ~isreal(fc) || ~isfinite(fc)
            error('f(x) không xác định tại x = %g.', c);
        end
        saiSoHienTai = (b - a)/2;
        bang(n, :) = [n a b c fc saiSoHienTai];
        if fc == 0 || saiSoHienTai < saiSo
            r = c;
            if abs(fc) > gioiHan
                error('f(x) đổi dấu do gián đoạn tại x ≈ %g, không phải nghiệm.', c);
            end
            return;
        end
        if fa*fc < 0
            b = c;
        else
            a = c;
            fa = fc;
        end
    end
    error('Không đạt sai số sau %d lần lặp. Hãy tăng sai số cho phép.', nMax);
end
