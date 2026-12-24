function xuLyNoiSuy(app)
%XULYNOISUY  Hàm xử lý giao diện của PPTinhApp.
    try
        app.KetQuaNSField.Value = '';
        app.DaThucArea.Value = {''};
        x = docDaySo(app.XNSField.Value, 'x');
        y = docDaySo(app.YNSField.Value, 'y');
        coGiaTri = ~isempty(strtrim(app.XTimField.Value));
        xq = [];
        if coGiaTri
            xq = docSo(app.XTimField.Value, 'cần nội suy');
        end
        le = 0.1*(max(x) - min(x));
        X = linspace(min([x xq]) - le, max([x xq]) + le, 500);
        if strcmp(app.PPNoiSuyDropDown.Value, 'Newton')
            [p, c, ~, Y] = noiSuyNewton(x, y, X);
            [~, ~, ~, v] = noiSuyNewton(x, y, xq);
            dang = {'Dạng Newton:', ['P(x) = ' chuoiNewton(x, c)]};
        else
            [p, Y] = noiSuyLagrange(x, y, X);
            [~, v] = noiSuyLagrange(x, y, xq);
            dang = [{'Dạng Lagrange: P(x) ='}, chuoiLagrange(x, y)];
        end
        khaiTrien = ['P(x) = ' chuoiDaThuc(p, max(abs(x)), max(abs(y)))];
        app.DaThucArea.Value = [dang, {'', 'Dạng khai triển:', khaiTrien}];
        ax = app.DoThiNoiSuyAxes;
        cla(ax);
        plot(ax, X, Y, 'b-', 'LineWidth', 1.5);
        hold(ax, 'on');
        plot(ax, x, y, 'ko', 'MarkerFaceColor', 'k');
        ten = {'Đa thức nội suy', 'Dữ liệu'};
        if coGiaTri
            app.KetQuaNSField.Value = sprintf('%.10g', v);
            plot(ax, xq, v, 'rs', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
            ten{end+1} = 'Giá trị nội suy';
            if xq < min(x) || xq > max(x)
                app.DaThucArea.Value = [{'Lưu ý: x nằm ngoài khoảng dữ liệu (ngoại suy).'}, ...
                    dang, {'', 'Dạng khai triển:', khaiTrien}];
            end
        end
        hold(ax, 'off');
        grid(ax, 'on');
        legend(ax, ten, 'Location', 'best');
    catch err
        baoLoi(app, err);
    end
end
