function baoLoi(app, err)
%BAOLOI  Hàm xử lý giao diện của PPTinhApp.
    uialert(app.UIFigure, err.message, 'Lỗi', 'Icon', 'error');
end
