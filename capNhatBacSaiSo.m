function capNhatBacSaiSo(app)
%CAPNHATBACSAISO  Hàm xử lý giao diện của PPTinhApp.
    if strcmp(app.PPDaoHamDropDown.Value, 'Xấp xỉ trung tâm')
        app.BacDropDown.Items = {'O(h^2)', 'O(h^4)'};
        app.BacDropDown.Value = 'O(h^2)';
    else
        app.BacDropDown.Items = {'O(h)', 'O(h^2)'};
        app.BacDropDown.Value = 'O(h)';
    end
end
