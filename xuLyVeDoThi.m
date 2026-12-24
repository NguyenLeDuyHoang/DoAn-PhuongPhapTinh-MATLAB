function xuLyVeDoThi(app)
%XULYVEDOTHI  Hàm xử lý giao diện của PPTinhApp.
    try
        f = phanTichHam(app.PhuongTrinhField.Value);
        a = docSo(app.ACanField.Value, 'cận a');
        b = docSo(app.BCanField.Value, 'cận b');
        if a >= b, error('Cần a < b.'); end
        veNghiem(app, f, a, b);
    catch err
        baoLoi(app, err);
    end
end
