function capNhatPhi(app)
%CAPNHATPHI  Hàm xử lý giao diện của PPTinhApp.
    if strcmp(app.PPNghiemDropDown.Value, 'Lặp đơn')
        app.PhiField.Enable = 'on';
    else
        app.PhiField.Enable = 'off';
    end
end
