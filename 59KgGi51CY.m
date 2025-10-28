function solution = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   solution - 解向量 x

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵（对于唯一解的情况）
    if m ~= n
        warning('系数矩阵不是方阵，可能无解或有无穷多解');
    end
    
    % 检查矩阵的条件数，判断是否为病态矩阵
    cond_num = cond(A);
    if cond_num > 1e12
        warning('系数矩阵接近奇异，解可能不稳定');
    end
    
    % 求解线性方程组
    if cond_num < 1e12
        % 使用左除法求解（MATLAB推荐方法）
        solution = A \ b;
    else
        % 如果矩阵病态，使用伪逆求解
        solution = pinv(A) * b;
    end
    
    % 验证解的正确性
    residual = norm(A * solution - b);
    fprintf('解的残差: %.2e\n', residual);
    
    % 显示解
    fprintf('线性方程组的解为:\n');
    for i = 1:length(solution)
        fprintf('x(%d) = %.6f\n', i, solution(i));
    end
end