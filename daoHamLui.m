function d = daoHamLui(f, x0, h, bac)
%DAOHAMLUI  Xấp xỉ lùi, sai số O(h) (bac = 1) hoặc O(h^2) (bac = 2).
    switch bac
        case 1
            d = (f(x0) - f(x0 - h))/h;
        case 2
            d = (3*f(x0) - 4*f(x0 - h) + f(x0 - 2*h))/(2*h);
        otherwise
            error('Xấp xỉ lùi chỉ hỗ trợ O(h) và O(h^2).');
    end
end
