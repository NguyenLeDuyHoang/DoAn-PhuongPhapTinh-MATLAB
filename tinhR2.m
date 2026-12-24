function R2 = tinhR2(y, yMoHinh)
%TINHR2  Hệ số xác định R^2 trên dữ liệu gốc.
    Sr = sum((y - yMoHinh).^2);
    St = sum((y - mean(y)).^2);
    if St == 0
        R2 = double(Sr <= 1e-12*max(1, sum(y.^2)));
    else
        R2 = 1 - Sr/St;
    end
end
