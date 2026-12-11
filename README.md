# Instabilité de von Kármán – simulation Lattice Boltzmann (MATLAB)

Projet réalisé par **Antoine Nowak** et **Gaspard Vigneau-Filatre** (ENSTA Paris, février 2026).

On simule un écoulement 2D entre deux plaques (profil de Poiseuille en entrée) qui rencontre un obstacle, avec la **méthode de Boltzmann sur réseau (LBM, modèle D2Q9)**. Derrière l'obstacle, le sillage se déstabilise et des tourbillons se détachent : c'est l'instabilité de von Kármán.

![Écoulement autour d'une grappe de raisin](media/raisin.gif)

*Grappe de six disques, 3 000 itérations. De haut en bas : norme de la vitesse, lignes de courant, vorticité.*

## Méthode

- **Réseau D2Q9** : 400 × 100 nœuds, 9 directions de propagation par nœud, poids 4/9, 1/9 et 1/36.
- **Équilibre** : distribution d'équilibre au second ordre en vitesse (`f_eq.m`).
- **Collision BGK** : relaxation vers l'équilibre avec un temps τ = 3ν + 1/2 (`collision.m`).
- **Obstacles et parois** : condition de *bounce-back*, où les particules qui touchent un obstacle repartent dans la direction opposée.
- **Propagation** : chaque population avance d'une maille dans sa direction (`propagation.m`).
- **Conditions aux limites** : profil de Poiseuille imposé en entrée (u_max = 0,1), densité imposée en sortie (conditions de type Zou-He).
- **Post-traitement** : norme de la vitesse, lignes de courant et vorticité, enregistrées en vidéo à chaque pas.

Paramètres : viscosité ν = 0,02, u_max = 0,1.

## Résultats

| Disque | Plaque verticale |
| --- | --- |
| ![Disque](media/cercle.gif) | ![Plaque](media/barre.gif) |

Sur 800 itérations, on voit se former les deux tourbillons de recirculation derrière l'obstacle. Il faut simuler plus longtemps (quelques milliers d'itérations, comme pour la grappe de raisin) pour que le sillage devienne instable et que les tourbillons se détachent alternativement.

La démarche complète (modèle, bounce-back, conditions aux limites, algorithme) est dans la [présentation](presentation.pdf).

Nous avons aussi testé d'autres obstacles (profil d'aile NACA, triangle, voiture de profil…) dans une version intermédiaire du code : voir [`essais/`](essais/).

## Lancer la simulation

Dans MATLAB, depuis le dossier du projet :

```matlab
main_project
```

- **Obstacle** : `main_project.m` contient trois blocs (disque, plaque, grappe de raisin). Décommente celui que tu veux et commente les autres.
- **Durée** : `tmax` (800 par défaut). Monte à 3000 ou plus pour voir le lâcher de tourbillons.
- La vidéo est enregistrée sous le nom donné à `VideoWriter`. Change-le pour ne pas écraser la précédente.

## Fichiers

| Fichier | Rôle |
| --- | --- |
| `main_project.m` | Script principal : maillage, obstacle, conditions aux limites, boucle en temps, affichage |
| `f_eq.m` | Distributions d'équilibre |
| `collision.m` | Collision BGK et bounce-back sur les obstacles |
| `propagation.m` | Propagation des 9 populations |
| `ro.m`, `u.m` | Densité et vitesse macroscopiques |
| `presentation.pdf` | Présentation du projet |
| `media/` | Animations des résultats |
| `essais/` | Version intermédiaire avec d'autres obstacles testés (aile NACA, triangle, voiture…) |
