function xuLyTichPhan(app)
%XULYTICHPHAN  Hàm xử lý giao diện của PPTinhApp.
    try
        app.KetQuaTPField.Value = '';
        app.ChiTietTPArea.Value = {''};
        tuHam = strcmp(app.NguonTPDropDown.Value, 'Hàm số');
        if tuHam
            f = phanTichHam(app.HamTPField.Value);
            a = docSo(app.ATPField.Value, 'cận a');
            b = docSo(app.BTPField.Value, 'cận b');
            N = docSo(app.NField.Value, 'số đoạn N');
            if N < 1 || N ~= round(N) || N > 1e6
                error('N phải là số nguyên từ 1 đến 1000000.');
            end
            if a == b, error('Hai cận đang bằng nhau.'); end
            x = linspace(a, b, N + 1);
            y = f(x);
            if ~isreal(y) || any(~isfinite(y))
                error('f(x) không xác định tại một số điểm trong [a, b].');
            end
        else
            x = docDaySo(app.XTPField.Value, 'x');
            y = docDaySo(app.YTPField.Value, 'y');
            if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
            [x, k] = sort(x);
            y = y(k);
            if any(diff(x) == 0), error('Các giá trị x không được trùng nhau.'); end
            a = x(1);
            b = x(end);
            if ~isempty(strtrim(app.ATPField.Value))
                a = docSo(app.ATPField.Value, 'cận a');
            end
            if ~isempty(strtrim(app.BTPField.Value))
                b = docSo(app.BTPField.Value, 'cận b');
            end
            if a >= b, error('Với dữ liệu bảng cần a < b.'); end
            lech = 1e-6*min(diff(x));
            if min(abs(x - a)) > lech || min(abs(x - b)) > lech
                error('Cận a, b phải trùng với điểm dữ liệu (hoặc để trống).');
            end
            chon = x >= a - lech & x <= b + lech;
            x = x(chon);
            y = y(chon);
            N = numel(x) - 1;
        end
        switch app.PPTichPhanDropDown.Value
            case 'Hình thang'
                I = tichPhanHinhThang(x, y);
            case 'Simpson 1/3'
                I = tichPhanSimpson13(x, y);
            otherwise
                I = tichPhanSimpson38(x, y);
        end
        app.KetQuaTPField.Value = sprintf('%.10g', I);
        thongTin = {sprintf('%s, N = %d đoạn, từ %.6g đến %.6g', ...
            app.PPTichPhanDropDown.Value, N, a, b)};

        ax = app.DoThiTichPhanAxes;
        cla(ax);
        if tuHam
            X = linspace(a, b, 500);
            area(ax, X, giaTriThuc(f(X)), 'FaceColor', [0.75 0.85 1]);
            try
                dung = integral(f, a, b);
                thongTin{end+1} = sprintf('Giá trị tham chiếu (integral): %.10g', dung);
                thongTin{end+1} = sprintf('Sai số tuyệt đối: %.3g', abs(I - dung));
            catch
                thongTin{end+1} = 'Không có giá trị tham chiếu.';
            end
        else
            area(ax, x, y, 'FaceColor', [0.75 0.85 1]);
        end
        app.ChiTietTPArea.Value = thongTin;
        hold(ax, 'on');
        if numel(x) <= 200
            plot(ax, x, y, 'ko-', 'MarkerFaceColor', 'k');
            legend(ax, {'Miền tích phân', 'Các điểm chia'}, 'Location', 'best');
        else
            legend(ax, {'Miền tích phân'}, 'Location', 'best');
        end
        hold(ax, 'off');
        grid(ax, 'on');
    catch err
        baoLoi(app, err);
    end
end
