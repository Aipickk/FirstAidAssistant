# First Aid Assistant

**For World of Warcraft: Forever.** A small window that tells you which bandage to make next to level First Aid from 1 to 300, the cloth you still need, every First Aid recipe of WoW Forever and where to learn it, and how to get the Expert and Artisan ranks.

## Features

- Detects your First Aid skill and shows the current step of the route: the bandage, its range, and about how many crafts are left.
- Lists the cloth for the rest of the step, with what you have in your bags and bank (green when you have enough, red when you don't).
- Tells you where to get each recipe of the route: already known, at the trainer, the manual to buy and its vendor (for your faction), or the doctor who teaches the last bandages.
- Recipes tab: all 30 First Aid recipes of WoW Forever (bandages, healing potions, anti-venoms, poultices, tourniquets, first aid kit and camp blueprints), sorted by skill, with what you already know in green and where to learn the rest: trainer, vendor and zone, monster with its zone and level, or quest with its zone and level. Each recipe also lists its materials and where to get each one: Herbalism zones, monsters with their zone and level, vendors of your faction, Skinning, or other First Aid crafts.
- **Bandage button**: a small button that uses your best bandage in one click (the best one in your bags that your skill allows), with how many you have and the seconds left on Recently Bandaged. Left click bandages you, right click bandages your target (a friendly player or your pet). Shift + drag to move it. Its attributes can only change out of combat, so a new bandage is picked when the fight ends.
- Reminds you to train the next rank when you reach it: Journeyman at the trainer, the Expert book and who sells it, and the Artisan quest Triage with the doctor of your faction.
- Shopping list from your current skill to 300, with a progress bar per cloth and a button to hide what you already have.
- **Auction House prices**: each missing material shows what it costs at the Auction House, with the total for the current step and for the whole shopping list. Prices come from your own Auction House searches, from Gold Rush when it is installed (full scans), or from Auctionator or TSM. The tooltip shows the price of one unit, where it comes from and how old it is. Materials sold by a merchant (threads, dyes, salt, flux, vials, spices...) are left out. Can be turned off in the settings.
- When you have not learned First Aid yet, it shows the trainers of your faction.
- Opens by itself next to the First Aid window, and closes with it. You can turn this off in the settings.
- Recipe and item names come from the game, so they appear in your client's language. The interface is in English and French.
- Hover a recipe or a cloth to see its tooltip.
- **Camp tab**: the camp objects of the profession (First Aid Kit (trainer, skill 20), Toxin Study (blueprint from Commander Springvale, Shadowfang Keep, skill 140) and Plague Doctor's Laboratory (blueprint from Doctor Theolen Krastinov, Scholomance, skill 300)), whether you know each one, and its materials. Below, every reputation your recipes ask for: your standing, how much you still need, and how to gain it (repeatable turn-ins with the items and how many, quests and zones). Recipes sold against a reputation also show how much you still need.

## Commands

- `/faid` or `/secours`: show or hide the window
- `/faid list` or `/secours courses`: open the shopping list tab
- **Prix à l'hôtel des ventes** : chaque composant qui manque affiche son prix à l'hôtel des ventes, avec le total pour l'étape en cours et pour toute la liste de courses. Les prix viennent de tes propres recherches à l'hôtel des ventes, de Gold Rush s'il est installé (relevés complets), ou d'Auctionator ou TSM. L'infobulle montre le prix d'une unité, d'où il vient et de quand il date. Les composants vendus par un marchand (fils, teintures, sel, flux, fioles, épices…) sont laissés de côté. Se désactive dans les réglages.
- `/faid recipes` or `/secours recettes`: open the recipes tab
- `/faid bandage` or `/secours bandage`: show or hide the bandage button
- `/faid reset`: move the window and the bandage button back to their default positions
- `/faid minimap` or `/secours minicarte`: show or hide the minimap button
- `/faid help` or `/secours aide`: list the commands

## Minimap button and settings

- A button sits around the minimap: left click opens or closes the window, right click opens the settings, and you can drag it around the minimap.
- First Aid Assistant has its own page in the game menu: Options > AddOns > First Aid Assistant. It has a checkbox for the minimap button and one for opening automatically next to the First Aid window, and one for the bandage button.

## Notes

- The bank is only counted after you have opened it once in the session.
- The route follows Wowhead's WoW Forever First Aid leveling guide ("Tried & Tested in Forever", November 2026). Craft counts are estimates: each craft does not always give a skill point.
- Recipe sources come from Wowhead's WoW Forever database (November 2026). Wowhead says that Heavy Mageweave, Runecloth and Heavy Runecloth Bandages are taught by the Triage doctors as in Classic, which is not yet confirmed on a live realm.

## License

MIT. Made by Aipickk.

## Names in French

On a French client, the names of vendors, trainers, monsters, quests and containers are shown in French. They come from the French World of Warcraft Classic database of pfQuest (github.com/shagu/pfQuest, MIT license). Names that WoW Forever added since Classic come from Wowhead's French WoW Forever pages.

## Fonts

The window uses Rajdhani, under the SIL Open Font License (license files in Media/Fonts).

---

# Assistant Secourisme

**Pour World of Warcraft: Forever.** Une petite fenêtre qui te dit quel bandage faire pour monter le Secourisme de 1 à 300, le tissu qu'il te manque, toutes les recettes de Secourisme de WoW Forever et où les apprendre, et comment obtenir les rangs Expert et Artisan.

## Fonctions

- Détecte ta compétence de Secourisme et affiche l'étape actuelle de la route : le bandage, sa tranche et environ combien de fabrications il reste.
- Liste le tissu pour finir l'étape, avec ce que tu as dans tes sacs et ta banque (en vert quand tu en as assez, en rouge sinon).
- Indique où obtenir chaque recette de la route : déjà connue, chez le maître, le manuel à acheter et son vendeur (pour ta faction), ou le docteur qui enseigne les derniers bandages.
- Onglet Recettes : les 30 recettes de Secourisme de WoW Forever (bandages, potions de soins, anti-venins, cataplasmes, garrots, trousse de soins et plans de camp), triées par compétence, avec ce que tu connais déjà en vert et où apprendre le reste : maître, vendeur et zone, monstre avec sa zone et son niveau, ou quête avec sa zone et son niveau. Chaque recette affiche aussi ses composants et où trouver chacun : zones d'Herboristerie, monstres avec leur zone et leur niveau, vendeurs de ta faction, Dépeçage ou autres fabrications de Secourisme.
- **Bouton bandage** : un petit bouton qui utilise ton meilleur bandage en un clic (le meilleur de tes sacs que ta compétence permet d'utiliser), avec combien il t'en reste et les secondes restantes de « Récemment bandé ». Clic gauche pour te bander, clic droit pour bander ta cible (un joueur ami ou ton familier). Maj + glisser pour le déplacer. Le jeu ne permet de changer son bandage qu'hors combat : le nouveau bandage est choisi à la fin du combat.
- Te rappelle d'apprendre le rang suivant au bon moment : Compagnon chez le maître, le livre Expert et qui le vend, et la quête Artisan « Triage » avec le docteur de ta faction.
- Liste de courses de ta compétence actuelle jusqu'à 300, avec une barre de progression par tissu et un bouton pour masquer ce que tu as déjà.
- Si tu n'as pas encore appris le Secourisme, il affiche les maîtres de ta faction.
- S'ouvre tout seul à côté de la fenêtre de Secourisme et se ferme avec elle. Tu peux le désactiver dans les réglages.
- Les noms des recettes et des objets viennent du jeu, dans la langue de ton client. L'interface est en français et en anglais.
- Survole une recette ou un tissu pour voir son infobulle.
- **Onglet Camp** : les objets de camp du métier (Trousse de premiers soins (maître, compétence 20), Étude des toxines (plan sur le Commandant Printeval, Donjon d'Ombrecroc, compétence 140) et Laboratoire de médecin de peste (plan sur le Docteur Theolen Krastinov, Scholomance, compétence 300)), si tu connais chacun, et ses composants. En dessous, chaque réputation que demandent tes recettes : où tu en es, combien il te manque et comment la gagner (objets à rendre en boucle et combien, quêtes et zones). Les recettes vendues contre une réputation indiquent aussi combien il te manque.

## Commandes

- `/secours` ou `/faid` : afficher ou cacher la fenêtre (`/secourisme` marche aussi)
- `/secours courses` ou `/faid list` : ouvrir l'onglet Courses
- `/secours recettes` ou `/faid recipes` : ouvrir l'onglet Recettes
- `/secours reset` : replacer la fenêtre et le bouton bandage à leur position de départ
- `/secours bandage` ou `/faid bandage` : afficher ou cacher le bouton bandage
- `/secours minicarte` ou `/faid minimap` : afficher ou cacher le bouton de la minicarte
- `/secours aide` ou `/faid help` : lister les commandes

## Bouton de la minicarte et réglages

- Un bouton se trouve autour de la minicarte : clic gauche pour ouvrir ou fermer la fenêtre, clic droit pour les réglages, et tu peux le faire glisser autour de la minicarte.
- Assistant Secourisme a sa page dans le menu du jeu : Options > AddOns > Assistant Secourisme. Elle contient une case pour le bouton de la minicarte et une pour l'ouverture automatique à côté de la fenêtre de Secourisme, et une pour le bouton bandage.

## Remarques

- La banque n'est comptée qu'après l'avoir ouverte une fois dans la session.
- La route suit le guide de montée de Secourisme de Wowhead pour WoW Forever (« Tried & Tested in Forever », novembre 2026). Le nombre de fabrications est une estimation : chaque fabrication ne donne pas toujours un point.
- Les sources des recettes viennent de la base de données Wowhead WoW Forever (novembre 2026). Selon Wowhead, le Bandage épais en tisse-mage, le Bandage en étoffe runique et le Bandage épais en étoffe runique sont enseignés par les docteurs de la quête Triage comme dans Classic, ce qui n'est pas encore confirmé sur un vrai royaume.

## Licence

MIT. Créé par Aipickk.

## Noms en français

Sur un client français, les noms des vendeurs, des maîtres, des monstres, des quêtes et des coffres sont en français. Ils viennent de la base française de World of Warcraft Classic de pfQuest (github.com/shagu/pfQuest, licence MIT). Les noms que WoW Forever a ajoutés depuis Classic viennent des pages françaises WoW Forever de Wowhead.

## Polices

La fenêtre utilise Rajdhani, sous licence SIL Open Font License (fichiers de licence dans Media/Fonts).
