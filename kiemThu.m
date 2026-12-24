function kiemThu
%KIEMTHU  Chạy thử từng phương pháp và so với giá trị đúng.
%   Gõ kiemThu trong Command Window.
    soSai = 0;

    disp('--- TÌM NGHIỆM ---');
    f = phanTichHam('x^3 - x - 2');
    g = phanTichHam('exp(-x) = x');
    [r, n] = chiaDoi(f, 1, 2, 1e-8);
    kt('Chia đôi      x^3-x-2', r, 1.5213797068, 1e-7);
    fprintf('      số lần lặp: %d\n', n);
    [r, n] = lapDon(f, 1, 2, 1e-8);
    kt('Lặp đơn       x^3-x-2', r, 1.5213797068, 1e-7);
    fprintf('      số lần lặp: %d\n', n);
    [r, n] = newtonTiepTuyen(f, 1, 2, 1e-8);
    kt('Newton        x^3-x-2', r, 1.5213797068, 1e-7);
    fprintf('      số lần lặp: %d\n', n);
    kt('Lặp đơn (phi) e^-x = x', lapDon(g, 0, 1, 1e-8, phanTichHam('exp(-x)')), 0.5671432904, 1e-7);

    disp('--- NỘI SUY ---');
    x = [1 2 3 4];
    y = [1 8 27 64];
    [p, ~, ~, v] = noiSuyNewton(x, y, 2.5);
    kt('Newton   P(2.5)', v, 15.625, 1e-9);
    kt('Newton   hệ số bậc 3', p(1), 1, 1e-9);
    [p, v] = noiSuyLagrange(x, y, 2.5);
    kt('Lagrange P(2.5)', v, 15.625, 1e-9);
    kt('Lagrange hệ số bậc 3', p(1), 1, 1e-9);

    disp('--- HỒI QUY ---');
    [~, m] = hoiQuyTuyenTinh(1:5, [2.2 3.9 6.1 8 9.8]);
    kt('Tuyến tính  y(6)', m(6), 11.79, 1e-9);
    [~, m] = hoiQuyLuyThua(1:5, 2*(1:5).^1.5);
    kt('Lũy thừa    y(6)', m(6), 2*6^1.5, 1e-9);
    [~, m] = hoiQuyHamMu(1:5, 3*2.^(1:5));
    kt('Hàm mũ      y(6)', m(6), 192, 1e-9);
    [~, m] = hoiQuyMuE(1:5, 2*exp(0.5*(1:5)));
    kt('Mũ e        y(6)', m(6), 2*exp(3), 1e-9);
    [~, m] = hoiQuyLogarit(1:5, 1 + 2*log(1:5));
    kt('Logarit     y(6)', m(6), 1 + 2*log(6), 1e-9);

    disp('--- ĐẠO HÀM exp(x) tại 0, h = 0.1 ---');
    e = phanTichHam('e^x');
    kt('Tiến      O(h)  ', daoHamTien(e, 0, 0.1, 1), 1.0517091808, 1e-9);
    kt('Tiến      O(h^2)', daoHamTien(e, 0, 0.1, 2), 0.9964045706, 1e-9);
    kt('Lùi       O(h)  ', daoHamLui(e, 0, 0.1, 1), 0.9516258196, 1e-9);
    kt('Lùi       O(h^2)', daoHamLui(e, 0, 0.1, 2), 0.9969054047, 1e-9);
    kt('Trung tâm O(h^2)', daoHamTrungTam(e, 0, 0.1, 2), 1.0016675002, 1e-9);
    kt('Trung tâm O(h^4)', daoHamTrungTam(e, 0, 0.1, 4), 0.9999966627, 1e-9);
    xd = 0:0.1:0.4;
    kt('Dữ liệu x^2, trung tâm', daoHamDuLieu(xd, xd.^2, 0.2, 'trungtam', 2), 0.4, 1e-9);
    kt('Dữ liệu x^2, tiến O(h^2)', daoHamDuLieu(xd, xd.^2, 0, 'tien', 2), 0, 1e-9);
    kt('Dữ liệu x^2, lùi O(h^2)', daoHamDuLieu(xd, xd.^2, 0.4, 'lui', 2), 0.8, 1e-9);

    disp('--- TÍCH PHÂN sin(x) từ 0 đến pi, N = 6 ---');
    X = linspace(0, pi, 7);
    Y = sin(X);
    kt('Hình thang ', tichPhanHinhThang(X, Y), 1.9540972333, 1e-9);
    kt('Simpson 1/3', tichPhanSimpson13(X, Y), 2.0008631897, 1e-9);
    kt('Simpson 3/8', tichPhanSimpson38(X, Y), 2.0020098465, 1e-9);
    xd = 0:0.5:3;
    kt('Dữ liệu x^2, hình thang', tichPhanHinhThang(xd, xd.^2), 9.125, 1e-9);
    kt('Dữ liệu x^2, Simpson 1/3', tichPhanSimpson13(xd, xd.^2), 9, 1e-9);
    kt('Dữ liệu x^2, Simpson 3/8', tichPhanSimpson38(xd, xd.^2), 9, 1e-9);

    fprintf('\nSố trường hợp sai: %d\n', soSai);

    function kt(ten, giaTri, dung, dungSai)
        if abs(giaTri - dung) <= dungSai
            kq = 'ĐẠT';
        else
            kq = 'SAI';
            soSai = soSai + 1;
        end
        fprintf('%s  %s: %.10g (đúng: %.10g)\n', kq, ten, giaTri, dung);
    end
end
