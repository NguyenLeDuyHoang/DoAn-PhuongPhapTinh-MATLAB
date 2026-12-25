function d = daoHamTrungTam(f, x0, h, bac)
%DAOHAMTRUNGTAM  Xấp xỉ trung tâm, sai số O(h^2) (bac = 2) hoặc O(h^4) (bac = 4).
    switch bac
        case 2
            d = (f(x0 + h) - f(x0 - h))/(2*h);
        case 4
            d = (-f(x0 + 2*h) + 8*f(x0 + h) - 8*f(x0 - h) + f(x0 - 2*h))/(12*h);
        otherwise
            error('Xấp xỉ trung tâm chỉ hỗ trợ O(h^2) và O(h^4).');
    end
end
