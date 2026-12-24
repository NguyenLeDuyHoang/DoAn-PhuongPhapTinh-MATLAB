function dong = chuoiLagrange(x, y)
%CHUOILAGRANGE  Mỗi dòng là một hạng tử y_i * L_i(x).
    n = numel(x);
    dong = cell(1, n);
    for i = 1:n
        mau = prod(x(i) - x([1:i-1, i+1:n]));
        s = sprintf('(%.6g/%.6g)', y(i), mau);
        for j = [1:i-1, i+1:n]
            if x(j) == 0
                s = [s '*x'];
            elseif x(j) > 0
                s = [s sprintf('*(x - %.6g)', x(j))];
            else
                s = [s sprintf('*(x + %.6g)', -x(j))];
            end
        end
        if i > 1, s = ['+ ' s]; end
        dong{i} = s;
    end
end
