function [d, h] = daoHamDuLieu(x, y, x0, phuongPhap, bac)
%DAOHAMDULIEU  Đạo hàm tại x0 từ bảng dữ liệu (x, y).
%   phuongPhap: 'tien', 'lui' hoặc 'trungtam'. x0 phải là một điểm trong bảng.
    x = x(:).';
    y = y(:).';
    n = numel(x);
    if n ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    if n < 2, error('Cần ít nhất 2 điểm.'); end
    [x, thuTu] = sort(x);
    y = y(thuTu);
    if any(diff(x) == 0), error('Các giá trị x không được trùng nhau.'); end

    lechChoPhep = 1e-6*min(diff(x));
    [lech, i] = min(abs(x - x0));
    if lech > lechChoPhep
        error('x = %g không trùng điểm dữ liệu nào.', x0);
    end
    f = @(t) traBang(x, y, t, lechChoPhep);
    switch phuongPhap
        case 'tien'
            if i == n, error('Điểm cuối bảng không dùng được xấp xỉ tiến.'); end
            h = x(i+1) - x(i);
            d = daoHamTien(f, x(i), h, bac);
        case 'lui'
            if i == 1, error('Điểm đầu bảng không dùng được xấp xỉ lùi.'); end
            h = x(i) - x(i-1);
            d = daoHamLui(f, x(i), h, bac);
        case 'trungtam'
            if i == 1 || i == n, error('Điểm đầu/cuối bảng không dùng được xấp xỉ trung tâm.'); end
            h = x(i+1) - x(i);
            d = daoHamTrungTam(f, x(i), h, bac);
        otherwise
            error('Phương pháp đạo hàm không hợp lệ.');
    end
end

function v = traBang(x, y, t, lechChoPhep)
    [lech, k] = min(abs(x - t));
    if lech > lechChoPhep
        error('Thiếu điểm x = %g: công thức này cần đủ các điểm cách đều nhau.', t);
    end
    v = y(k);
end
