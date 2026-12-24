function xuLyDoiNguonTP(app)
%XULYDOINGUONTP  Hàm xử lý giao diện của PPTinhApp.
    capNhatNguonTP(app);
    if strcmp(app.NguonTPDropDown.Value, 'Hàm số')
        app.ATPField.Value = '0';
        app.BTPField.Value = 'pi';
    else
        app.ATPField.Value = '';
        app.BTPField.Value = '';
    end
end
