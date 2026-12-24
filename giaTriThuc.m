function y = giaTriThuc(y)
%GIATRITHUC  Thay giá trị phức hoặc vô hạn bằng NaN để vẽ đồ thị.
    y(abs(imag(y)) > 0) = NaN;
    y = real(y);
    y(~isfinite(y)) = NaN;
end
