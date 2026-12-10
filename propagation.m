 function [f1, f2, f3, f4, f5, f6, f7, f8, f9] = propagation(f1, f2, f3, f4, f5, f6, f7, f8, f9, N_y, N_x)
    % direction 2 
    f_new = zeros(N_y, N_x);
    f_new(:, 2:N_x) = f2(:, 1:N_x-1);
    f_new(:, 1) = f2(:, N_x);
    f2 = f_new;

    % direction 3 
    f_new = zeros(N_y, N_x);
    f_new(2:N_y, :) = f3(1:N_y-1, :);
    f_new(1, :) = f3(N_y, :);
    f3 = f_new;

    % direction 4 
    f_new = zeros(N_y, N_x);
    f_new(:, 1:N_x-1) = f4(:, 2:N_x);
    f_new(:, N_x)= f4(:, 1);
    f4 = f_new;

    % direction 5 
    f_new = zeros(N_y, N_x);
    f_new(1:N_y-1, :)= f5(2:N_y, :);
    f_new(N_y, :)= f5(1, :);
    f5 = f_new;

    % direction 6 
    f_new = zeros(N_y, N_x);
    f_new(2:N_y, 2:N_x) = f6(1:N_y-1, 1:N_x-1);
    f_new(1, 2:N_x)= f6(N_y, 1:N_x-1);
    f_new(2:N_y, 1)= f6(1:N_y-1, N_x);
    f_new(1, 1)= f6(N_y, N_x);
    f6 = f_new;

    % direction 7 
    f_new = zeros(N_y, N_x);
    f_new(2:N_y, 1:N_x-1) = f7(1:N_y-1, 2:N_x);
    f_new(1, 1:N_x-1) = f7(N_y, 2:N_x);
    f_new(2:N_y, N_x) = f7(1:N_y-1, 1);
    f_new(1, N_x) = f7(N_y, 1);
    f7 = f_new;

    % direction 8 
    f_new = zeros(N_y, N_x);
    f_new(1:N_y-1, 1:N_x-1) = f8(2:N_y, 2:N_x);
    f_new(N_y, 1:N_x-1) = f8(1, 2:N_x);
    f_new(1:N_y-1, N_x)= f8(2:N_y, 1);
    f_new(N_y, N_x)= f8(1, 1);
    f8 = f_new;

    % direction 9 
    f_new = zeros(N_y, N_x);
    f_new(1:N_y-1, 2:N_x) = f9(2:N_y, 1:N_x-1);
    f_new(N_y, 2:N_x) = f9(1, 1:N_x-1);
    f_new(1:N_y-1, 1)= f9(2:N_y, N_x);
    f_new(N_y, 1)= f9(1, N_x);
    f9 = f_new;
end
 
