function [ux, uy] = u(f1, f2, f3, f4, f5, f6, f7, f8, f9, ex, ey)

    rho = ro(f1, f2, f3, f4, f5, f6, f7, f8, f9);
    
    ux = (ex(1)*f1 + ex(2)*f2 + ex(3)*f3 + ex(4)*f4 + ex(5)*f5 + ex(6)*f6 + ex(7)*f7 + ex(8)*f8 + ex(9)*f9) ./ rho;

    uy = (ey(1)*f1 + ey(2)*f2 + ey(3)*f3 + ey(4)*f4 + ey(5)*f5 + ey(6)*f6 + ey(7)*f7 + ey(8)*f8 + ey(9)*f9) ./ rho;
end