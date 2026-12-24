function veNghiem(app, f, a, b)
%VENGHIEM  Hàm xử lý giao diện của PPTinhApp.
    le = 0.25*(b - a);
    X = linspace(a - le, b + le, 600);
    ax = app.DoThiNghiemAxes;
    cla(ax);
    plot(ax, X, giaTriThuc(f(X)), 'b-', 'LineWidth', 1.5);
    hold(ax, 'on');
    plot(ax, [X(1) X(end)], [0 0], 'k:');
    plot(ax, [a b], giaTriThuc(f([a b])), 'ks', 'MarkerSize', 7);
    hold(ax, 'off');
    grid(ax, 'on');
    legend(ax, {'f(x)', 'y = 0', 'Hai đầu khoảng'}, 'Location', 'best');
end
