function khoiTaoApp(app)

    app.GioiThieuArea.Value = { ...
        'Đồ án môn Thực hành Phương Pháp Tính', ...
        'Ứng dụng giải 5 bài toán: tìm nghiệm, nội suy, hồi quy, đạo hàm và tích phân.'};

    app.ThanhVienTable.ColumnName = {'STT'; 'Họ và tên'; 'MSSV'; 'Nhiệm vụ'};
    app.ThanhVienTable.ColumnWidth = {50, '2x', '1x', '3x'};
    app.ThanhVienTable.RowName = {};
    app.ThanhVienTable.Data = { ...
        1, 'Hồ Nguyễn Thành Phát', '24207079', 'Giao diện và Code'; ...
        2, 'Nguyễn Lê Duy Hoàng', '24207013', 'Giao diện và Code'; ...
        3, 'Lư Minh Nhật', '24207046', 'Báo cáo'; ...
        4, 'Nguyễn Thanh Phong', '24207058', 'Báo cáo'};

    capNhatPhi(app);
    capNhatNguonDH(app);
    capNhatBacSaiSo(app);
    capNhatNguonTP(app);
end
