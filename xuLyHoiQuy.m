function xuLyHoiQuy(app)
%XULYHOIQUY  Hàm xử lý giao diện của PPTinhApp.
    try
        app.KetQuaHQField.Value = '';
        app.PTHoiQuyArea.Value = {''};
        x = docDaySo(app.XHQField.Value, 'x');
        y = docDaySo(app.YHQField.Value, 'y');
        switch app.PPHoiQuyDropDown.Value
            case 'Tuyến tính'
                [~, moHinh, R2, pt] = hoiQuyTuyenTinh(x, y);
            case 'Lũy thừa'
                [~, moHinh, R2, pt] = hoiQuyLuyThua(x, y);
            case 'Hàm mũ'
                [~, moHinh, R2, pt] = hoiQuyHamMu(x, y);
            case 'Mũ e'
                [~, moHinh, R2, pt] = hoiQuyMuE(x, y);
            otherwise
                [~, moHinh, R2, pt] = hoiQuyLogarit(x, y);
        end
        app.PTHoiQuyArea.Value = {pt, sprintf('R^2 = %.6f', R2)};
        coGiaTri = ~isempty(strtrim(app.XDuDoanField.Value));
        xq = [];
        if coGiaTri
            xq = docSo(app.XDuDoanField.Value, 'cần dự đoán');
        end
        X = linspace(min([x xq]), max([x xq]), 500);
        ax = app.DoThiHoiQuyAxes;
        cla(ax);
        plot(ax, X, giaTriThuc(moHinh(X)), 'b-', 'LineWidth', 1.5);
        hold(ax, 'on');
        plot(ax, x, y, 'ko', 'MarkerFaceColor', 'k');
        ten = {'Đường hồi quy', 'Dữ liệu'};
        if coGiaTri
            v = moHinh(xq);
            if ~isreal(v) || ~isfinite(v)
                error('Mô hình không xác định tại x = %g.', xq);
            end
            app.KetQuaHQField.Value = sprintf('%.10g', v);
            plot(ax, xq, v, 'rs', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
            ten{end+1} = 'Dự đoán';
        end
        hold(ax, 'off');
        grid(ax, 'on');
        legend(ax, ten, 'Location', 'best');
    catch err
        baoLoi(app, err);
    end
end
