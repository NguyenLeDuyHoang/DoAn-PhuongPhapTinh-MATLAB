function f = phanTichHam(chuoi)
%PHANTICHHAM  Đổi chuỗi người dùng nhập thành function handle f(x).
%   Chấp nhận: x^3 - x - 2,  exp(-x) = x,  2x + sin(x),  e^x,  ln(x)
    s = strtrim(chuoi);
    s = strrep(strrep(strrep(s, '−', '-'), '×', '*'), 'π', 'pi');
    s = regexprep(s, '^\s*(y|[fg]\s*\(\s*x\s*\))\s*=', '');
    phan = strsplit(s, '=');
    if numel(phan) > 2
        error('Biểu thức chỉ được có tối đa một dấu "=".');
    elseif numel(phan) == 2
        if isempty(strtrim(phan{1})) || isempty(strtrim(phan{2}))
            error('Thiếu biểu thức ở một vế của dấu "=".');
        end
        s = ['(' phan{1} ')-(' phan{2} ')'];
    end
    s = strtrim(s);
    if isempty(s)
        error('Chưa nhập hàm số.');
    end
    if ~isempty(regexp(s, '[^A-Za-z0-9_\s\.\+\-\*/\^\(\),]', 'once'))
        error('Hàm số có ký tự không hợp lệ: %s', s);
    end

    % Chuẩn hóa: bỏ dấu chấm trước toán tử, đổi ln, thêm dấu nhân bị ẩn
    s = regexprep(s, '\.(?=[\*/\^])', '');
    s = regexprep(s, '(?<![A-Za-z_])ln(?=\s*\()', 'log');
    s = regexprep(s, '(?<![A-Za-z_\d\.])(\d+(?:\.\d*)?|\.\d+)\s*(?=(?![eE][\+\-]?\d)[A-Za-z\(])', '$1*');
    s = regexprep(s, '\)\s*(?=[A-Za-z0-9\(])', ')*');
    s = regexprep(s, '(?<![A-Za-z_])x\s*(?=[\(A-Za-z])', 'x*');
    s = regexprep(s, '(?<![A-Za-z_\d\.])e(?![A-Za-z_\d])', 'exp(1)');

    % Chỉ cho phép biến x và các hàm toán học quen thuộc
    hopLe = {'x','pi','sin','cos','tan','cot','sec','csc','asin','acos','atan', ...
             'sinh','cosh','tanh','exp','log','log10','log2','sqrt','abs','nthroot'};
    ten = regexp(s, '(?<![A-Za-z_\d\.])[A-Za-z_]\w*', 'match');
    for k = 1:numel(ten)
        if ~any(strcmp(ten{k}, hopLe))
            error('Không nhận ra "%s". Chỉ dùng biến x và các hàm sin, cos, exp, ln, sqrt, ...', ten{k});
        end
    end

    % Đổi sang phép toán từng phần tử để tính được trên vectơ
    s = regexprep(s, '([\*/\^])', '.$1');
    try
        f = str2func(['@(x) (' s ') + 0.*x']);
        f([0.5 1.5]);
    catch
        error('Biểu thức không hợp lệ: "%s". Kiểm tra lại ngoặc và toán tử.', strtrim(chuoi));
    end
end
