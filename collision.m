function [f1, f2, f3, f4, f5, f6, f7, f8, f9] = collision(tau, f1, f2, f3, f4, f5, f6, f7, f8, f9, obstacles, f_eq_1, f_eq_2, f_eq_3, f_eq_4, f_eq_5, f_eq_6, f_eq_7, f_eq_8, f_eq_9)
    
    % Direction 1 
    f1 = f1.*obstacles + (f1 - (1/tau)*(f1 - f_eq_1)).*(1 - obstacles);

    % inversion 2,4
    f2_col = f4.*obstacles + (f2 - (1/tau)*(f2 - f_eq_2)).*(1 - obstacles);
    f4_col = f2.*obstacles + (f4 - (1/tau)*(f4 - f_eq_4)).*(1 - obstacles);
    f2 = f2_col;
    f4 = f4_col;
    
    % inversion 3,5
    f3_col = f5.*obstacles + (f3 - (1/tau)*(f3 - f_eq_3)).*(1 - obstacles);
    f5_col = f3.*obstacles + (f5 - (1/tau)*(f5 - f_eq_5)).*(1 - obstacles);
    f3 = f3_col;
    f5 = f5_col;
    
    % inversion 6,8
    f6_col = f8.*obstacles + (f6 - (1/tau)*(f6 - f_eq_6)).*(1 - obstacles);
    f8_col = f6.*obstacles + (f8 - (1/tau)*(f8 - f_eq_8)).*(1 - obstacles);
    f6 = f6_col;
    f8 = f8_col;
    
    % inversion 7,9
    f7_col = f9.*obstacles + (f7 - (1/tau)*(f7 - f_eq_7)).*(1 - obstacles);
    f9_col = f7.*obstacles + (f9 - (1/tau)*(f9 - f_eq_9)).*(1 - obstacles);
    f7 = f7_col;
    f9 = f9_col;
end