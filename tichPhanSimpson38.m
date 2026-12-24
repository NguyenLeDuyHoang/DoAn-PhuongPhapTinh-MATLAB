function I = tichPhanSimpson38(x, y)
%TICHPHANSIMPSON38  Simpson 3/8: số đoạn N chia hết cho 3, x cách đều.
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    N = numel(x) - 1;
    if N < 3 || mod(N, 3) ~= 0
        error('Simpson 3/8 cần số đoạn N chia hết cho 3 (hiện N = %d).', N);
    end
    h = (x(end) - x(1))/N;
    if any(abs(diff(x) - h) > 1e-6*abs(h))
        error('Simpson 3/8 cần các điểm x cách đều nhau.');
    end
    heSo = 3*ones(1, N+1);
    heSo(1:3:end) = 2;
    heSo([1 end]) = 1;
    I = 3*h/8*sum(heSo.*y);
end
