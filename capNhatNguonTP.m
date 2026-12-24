function capNhatNguonTP(app)
    if strcmp(app.NguonTPDropDown.Value, 'Hàm số')
        tuHam = 'on';
        tuBang = 'off';
    else
        tuHam = 'off';
        tuBang = 'on';
    end
    app.HamTPField.Enable = tuHam;
    app.NField.Enable = tuHam;
    app.XTPField.Enable = tuBang;
    app.YTPField.Enable = tuBang;
end
