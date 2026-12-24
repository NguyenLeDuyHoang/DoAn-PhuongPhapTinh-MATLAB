function I = tichPhanSimpson13(x, y)
%TICHPHANSIMPSON13  Simpson 1/3: số đoạn N chẵn, x cách đều.
    x = x(:).';
    y = y(:).';
    if numel(x) ~= numel(y), error('Dãy x và y phải có cùng số phần tử.'); end
    N = numel(x) - 1;
    if N < 2 || mod(N, 2) ~= 0
        error('Simpson 1/3 cần số đoạn N chẵn (hiện N = %d).', N);
    end
    h = (x(end) - x(1))/N;
    if any(abs(diff(x) - h) > 1e-6*abs(h))
        error('Simpson 1/3 cần các điểm x cách đều nhau.');
    end
    I = h/3*(y(1) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)) + y(end));
end
