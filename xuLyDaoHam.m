function xuLyDaoHam(app)
%XULYDAOHAM  Hàm xử lý giao diện của PPTinhApp.
    try
        app.KetQuaDHField.Value = '';
        app.ChiTietDHArea.Value = {''};
        x0 = docSo(app.X0Field.Value, 'x cần tính đạo hàm');
        switch app.BacDropDown.Value
            case 'O(h)'
                bac = 1;
            case 'O(h^2)'
                bac = 2;
            otherwise
                bac = 4;
        end
        switch app.PPDaoHamDropDown.Value
            case 'Xấp xỉ tiến'
                ma = 'tien';
            case 'Xấp xỉ lùi'
                ma = 'lui';
            otherwise
                ma = 'trungtam';
        end
        tuHam = strcmp(app.NguonDHDropDown.Value, 'Hàm số');
        if tuHam
            f = phanTichHam(app.HamDHField.Value);
            h = docSo(app.HField.Value, 'bước h');
            if h <= 0, error('Bước h phải lớn hơn 0.'); end
            switch ma
                case 'tien'
                    d = daoHamTien(f, x0, h, bac);
                case 'lui'
                    d = daoHamLui(f, x0, h, bac);
                otherwise
                    d = daoHamTrungTam(f, x0, h, bac);
            end
        else
            x = docDaySo(app.XDHField.Value, 'x');
            y = docDaySo(app.YDHField.Value, 'y');
            [d, h] = daoHamDuLieu(x, y, x0, ma, bac);
        end
        if ~isreal(d) || ~isfinite(d)
            error('Không tính được đạo hàm: hàm không xác định tại các điểm cần dùng.');
        end
        app.KetQuaDHField.Value = sprintf('%.10g', d);
        thongTin = {sprintf('%s, sai số %s, h = %.6g', ...
            app.PPDaoHamDropDown.Value, app.BacDropDown.Value, h)};

        ax = app.DoThiDaoHamAxes;
        cla(ax);
        if tuHam
            X = linspace(x0 - 5*h, x0 + 5*h, 300);
            plot(ax, X, giaTriThuc(f(X)), 'b-', 'LineWidth', 1.5);
            y0 = f(x0);
            hNho = 1e-4*max(1, abs(x0));
            thamChieu = daoHamTrungTam(f, x0, hNho, 4);
            if isreal(thamChieu) && isfinite(thamChieu)
                thongTin{end+1} = sprintf('Giá trị tham chiếu (h rất nhỏ): %.10g', thamChieu);
                thongTin{end+1} = sprintf('Sai số tuyệt đối: %.3g', abs(d - thamChieu));
            end
        else
            [xs, k] = sort(x);
            ys = y(k);
            X = xs;
            plot(ax, xs, ys, 'bo-', 'LineWidth', 1.2);
            [~, i] = min(abs(xs - x0));
            y0 = ys(i);
        end
        app.ChiTietDHArea.Value = thongTin;
        hold(ax, 'on');
        doan = [x0 - (X(end) - X(1))/4, x0 + (X(end) - X(1))/4];
        plot(ax, doan, y0 + d*(doan - x0), 'r--', 'LineWidth', 1.2);
        plot(ax, x0, y0, 'ro', 'MarkerFaceColor', 'r');
        hold(ax, 'off');
        grid(ax, 'on');
        legend(ax, {'f(x)', 'Tiếp tuyến xấp xỉ', 'Điểm tính'}, 'Location', 'best');
    catch err
        baoLoi(app, err);
    end
end
