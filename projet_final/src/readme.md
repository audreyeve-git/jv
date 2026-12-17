# \# Sauver les papillons

Par Audrey-Êve Cardinal



Le but du jeu est de se rendre à la fin des trois niveaux en attrapant le plus de papillons possible. Pour ce faire, il suffit de les toucher, mais ils se sauvent si le personnage est trop lent. Il y a également des ennemis à éviter ou attaquer et des trous à éviter. Au début, j'avais décidé qu'il fallait attraper des papillons pour pouvoir se rendre au niveau suivant, mais finalement, j'ai décidé que les papillons attrapés ne sont que des points supplémentaires. Le joueur peut donc gagner un niveau en ne sauvant aucun papillon s'il le désire. J'ai fait ce choix parce que devoir absolument attraper tous les papillons avant d'arriver au portail (changement de niveau) était désagréable de mon point de vue.



#### \## Concepts utilisés



Pour ce jeu, j'ai utilisé la machine à états finis pour le joueur dans la scène player, des agents autonomes avec braquage pour le déplacement des papillons dans la scène butterfly et un shader pour le portail dans la scène portal.



#### \### Machine à états finis (joueur)



Le joueur a cinq états : Idle (debout), Run (course), Jump (saut), Attack (attaque) et Wall (déplacement sur le mur). Chaque état a un script (des actions) et une animation associée (pas nécessairement unique). Le script state\_machine.gd gère les états comme garder en mémoire l'état courant (current\_state) et appelle cet état jusqu'au moment où il détecte le signal Transitioned déclaré par base\_state.gd. Les fonctions et constantes communes à plus d'un état sont dans le script character\_body\_2d.gd comme la gestion de la gravité, par exemple.



Source de l'information : notes de cours



#### \### Agents autonomes avec braquage (papillons)



Chaque papillon est un agent autonome. Chaque papillon décide de son mouvement avec un vecteur de braquage (différence entre la vitesse désirée (desired) et sa vitesse actuelle (velocity) avec une force maximale). Les papillons peuvent être libres (\_free\_steering) : ils errent autour de leur position d'origine ou fuient le joueur s'il est trop près. Ils peuvent également être sauvés et donc suiveurs (\_follow\_steering) : après avoir été attrapé par le joueur, le papillon suit le joueur s'il est le premier papillon attrapé, sinon, il suit celui qui a été attrapé juste avant lui.



Source de l'information : notes de cours et aide de l'intelligence artificielle (Claude)



#### \### Shader (portail)



Le portail (portal) est un Area2D qui détecte le joueur pour le faire changer de niveau. Son apparence est composée de particules (CPUParticles2D) et d'un Sprite2D auquel est appliqué un shader (portal.gdshader). Le shader dessine les anneaux lumineux violets du portail. Le script portal.gd permet d'afficher l'écran de victoire du niveau (ou victoire finale si tel est le cas). 



Source d'information : notes de cours et aide de l'intelligence artificielle (Claude)



#### \## Ressources : 



##### Images :

Personnages (joueur et ennemis) : itch.io

Papillons : dessinés à l'aide de piskelapp.com

Sacs de poussière de fée (vies) : dessinés à l'aide de piskelapp.com

Image de fond (menu) : généré par copilot

Titre sur l'image de fond (menu) : généré par gemini

Tuiles du plancher, des murs et des plateformes : itch.io

Fond ciel : itch.io



##### Sons :

Musique de fond : générée par Soniva

Effets sonores : pixabay.com et itch.io

