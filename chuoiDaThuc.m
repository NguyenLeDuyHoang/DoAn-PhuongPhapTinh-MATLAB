function s = chuoiDaThuc(p, xMax, yMax)
%CHUOIDATHUC  Viết đa thức (hệ số từ bậc cao) thành chuỗi.
    n = numel(p);
    s = '';
    for i = 1:n
        bac = n - i;
        c = p(i);
        % Bỏ hạng tử chỉ là sai số làm tròn
        if abs(c)*xMax^bac <= 1e-10*yMax
            continue;
        end
        if isempty(s)
            if c < 0, s = '-'; end
        elseif c < 0
            s = [s ' - '];
        else
            s = [s ' + '];
        end
        heSo = sprintf('%.6g', abs(c));
        if bac == 0
            bien = '';
        elseif bac == 1
            bien = 'x';
        else
            bien = sprintf('x^%d', bac);
        end
        if isempty(bien)
            s = [s heSo];
        elseif strcmp(heSo, '1')
            s = [s bien];
        else
            s = [s heSo '*' bien];
        end
    end
    if isempty(s), s = '0'; end
end
