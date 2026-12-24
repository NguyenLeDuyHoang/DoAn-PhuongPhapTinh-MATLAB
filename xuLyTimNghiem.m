function xuLyTimNghiem(app)
%XULYTIMNGHIEM  Hàm xử lý giao diện của PPTinhApp.
    try
        app.NghiemField.Value = '';
        app.SoLanLapField.Value = '';
        app.GhiChuNghiemArea.Value = {''};
        app.BangLapTable.Data = [];
        f = phanTichHam(app.PhuongTrinhField.Value);
        a = docSo(app.ACanField.Value, 'cận a');
        b = docSo(app.BCanField.Value, 'cận b');
        saiSo = docSo(app.SaiSoField.Value, 'sai số');
        if a >= b, error('Cần a < b.'); end
        veNghiem(app, f, a, b);
        ghiChu = {};
        switch app.PPNghiemDropDown.Value
            case 'Chia đôi'
                [r, n, bang] = chiaDoi(f, a, b, saiSo);
                cot = {'k'; 'a'; 'b'; 'c'; 'f(c)'; '(b-a)/2'};
            case 'Lặp đơn'
                phi = [];
                chuoiPhi = regexprep(app.PhiField.Value, '^\s*x\s*=', '');
                if ~isempty(strtrim(chuoiPhi))
                    phi = phanTichHam(chuoiPhi);
                end
                [r, n, bang, ghiChu] = lapDon(f, a, b, saiSo, phi);
                cot = {'k'; 'x(k-1)'; 'x(k)'; 'f(x(k))'; '|x(k)-x(k-1)|'};
            otherwise
                [r, n, bang] = newtonTiepTuyen(f, a, b, saiSo);
                cot = {'k'; 'x(k-1)'; 'f'; 'f'''; 'x(k)'; '|x(k)-x(k-1)|'};
                if r < a || r > b
                    ghiChu = {'Lưu ý: nghiệm tìm được nằm ngoài [a, b].'};
                end
        end
        app.NghiemField.Value = sprintf('%.10g', r);
        app.SoLanLapField.Value = sprintf('%d', n);
        app.GhiChuNghiemArea.Value = [{sprintf('f(nghiệm) = %.3g', f(r))}, ghiChu];
        app.BangLapTable.ColumnName = cot;
        app.BangLapTable.Data = bang;
        ax = app.DoThiNghiemAxes;
        hold(ax, 'on');
        plot(ax, r, real(f(r)), 'ro', 'MarkerSize', 9, 'MarkerFaceColor', 'r');
        hold(ax, 'off');
        legend(ax, {'f(x)', 'y = 0', 'Hai đầu khoảng', 'Nghiệm'}, 'Location', 'best');
    catch err
        baoLoi(app, err);
    end
end
