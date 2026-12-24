function capNhatNguonDH(app)
%CAPNHATNGUONDH  Hàm xử lý giao diện của PPTinhApp.
    if strcmp(app.NguonDHDropDown.Value, 'Hàm số')
        tuHam = 'on';
        tuBang = 'off';
    else
        tuHam = 'off';
        tuBang = 'on';
    end
    app.HamDHField.Enable = tuHam;
    app.HField.Enable = tuHam;
    app.XDHField.Enable = tuBang;
    app.YDHField.Enable = tuBang;
end
