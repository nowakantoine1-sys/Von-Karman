function Fprop = propagation(F, N_y, N_x, ex, ey)
f_etoile = zeros(N_y, N_x, 9);

% direction 1 : repos
f_etoile(:,:,1) = F(:,:,1);

% direction 2 : ex=+1, ey=0 (droite)
f_etoile(:,2:N_x,2) = F(:,1:N_x-1,2);
f_etoile(:,1,2)     = F(:,N_x,2);

% direction 3 : ex=0, ey=+1 (vers indices y croissants)
f_etoile(2:N_y,:,3) = F(1:N_y-1,:,3);
f_etoile(1,:,3)     = F(N_y,:,3);

% direction 4 : ex=-1, ey=0 (gauche)
f_etoile(:,1:N_x-1,4) = F(:,2:N_x,4);
f_etoile(:,N_x,4)     = F(:,1,4);

% direction 5 : ex=0, ey=-1 (vers indices y decroissants)
f_etoile(1:N_y-1,:,5) = F(2:N_y,:,5);
f_etoile(N_y,:,5)     = F(1,:,5);

% direction 6 : ex=+1, ey=+1 (droite + bas)
f_etoile(2:N_y,2:N_x,6) = F(1:N_y-1,1:N_x-1,6);
f_etoile(1,2:N_x,6)     = F(N_y,1:N_x-1,6);
f_etoile(2:N_y,1,6)     = F(1:N_y-1,N_x,6);
f_etoile(1,1,6)         = F(N_y,N_x,6);

% direction 7 : ex=-1, ey=+1 (gauche + bas)
f_etoile(2:N_y,1:N_x-1,7) = F(1:N_y-1,2:N_x,7);
f_etoile(1,1:N_x-1,7)     = F(N_y,2:N_x,7);
f_etoile(2:N_y,N_x,7)     = F(1:N_y-1,1,7);
f_etoile(1,N_x,7)         = F(N_y,1,7);

% direction 8 : ex=-1, ey=-1 (gauche + haut)
f_etoile(1:N_y-1,1:N_x-1,8) = F(2:N_y,2:N_x,8);
f_etoile(N_y,1:N_x-1,8)     = F(1,2:N_x,8);
f_etoile(1:N_y-1,N_x,8)     = F(2:N_y,1,8);
f_etoile(N_y,N_x,8)         = F(1,1,8);

% direction 9 : ex=+1, ey=-1 (droite + haut)
f_etoile(1:N_y-1,2:N_x,9) = F(2:N_y,1:N_x-1,9);
f_etoile(N_y,2:N_x,9)     = F(1,1:N_x-1,9);
f_etoile(1:N_y-1,1,9)     = F(2:N_y,N_x,9);
f_etoile(N_y,1,9)         = F(1,N_x,9);

Fprop = f_etoile;
end