function [feq1, feq2, feq3, feq4, feq5, feq6, feq7, feq8, feq9] = f_eq(rho, ux, uy, ex, ey, w)
    u_sq = ux.^2 + uy.^2;

    n_u1 = ex(1)*ux + ey(1)*uy;
    feq1 = w(1) * rho .* (1 + 3*n_u1 + 4.5*(n_u1.^2) - 1.5*u_sq);
    
    n_u2 = ex(2)*ux + ey(2)*uy;
    feq2 = w(2) * rho .* (1 + 3*n_u2 + 4.5*(n_u2.^2) - 1.5*u_sq);
    
    n_u3 = ex(3)*ux + ey(3)*uy;
    feq3 = w(3) * rho .* (1 + 3*n_u3 + 4.5*(n_u3.^2) - 1.5*u_sq);
    
    n_u4 = ex(4)*ux + ey(4)*uy;
    feq4 = w(4) * rho .* (1 + 3*n_u4 + 4.5*(n_u4.^2) - 1.5*u_sq);
    
    n_u5 = ex(5)*ux + ey(5)*uy;
    feq5 = w(5) * rho .* (1 + 3*n_u5 + 4.5*(n_u5.^2) - 1.5*u_sq);
    
    n_u6 = ex(6)*ux + ey(6)*uy;
    feq6 = w(6) * rho .* (1 + 3*n_u6 + 4.5*(n_u6.^2) - 1.5*u_sq);
    
    n_u7 = ex(7)*ux + ey(7)*uy;
    feq7 = w(7) * rho .* (1 + 3*n_u7 + 4.5*(n_u7.^2) - 1.5*u_sq);
    
    n_u8 = ex(8)*ux + ey(8)*uy;
    feq8 = w(8) * rho .* (1 + 3*n_u8 + 4.5*(n_u8.^2) - 1.5*u_sq);
    
    n_u9 = ex(9)*ux + ey(9)*uy;
    feq9 = w(9) * rho .* (1 + 3*n_u9 + 4.5*(n_u9.^2) - 1.5*u_sq);
end