function d = daoHamTien(f, x0, h, bac)
%DAOHAMTIEN  Xấp xỉ tiến, sai số O(h) (bac = 1) hoặc O(h^2) (bac = 2).
    switch bac
        case 1
            d = (f(x0 + h) - f(x0))/h;
        case 2
            d = (-f(x0 + 2*h) + 4*f(x0 + h) - 3*f(x0))/(2*h);
        otherwise
            error('Xấp xỉ tiến chỉ hỗ trợ O(h) và O(h^2).');
    end
end
