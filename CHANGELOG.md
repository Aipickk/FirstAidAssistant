# Changelog

## 1.5.0

English:
- New: Auction House prices of the materials (idea from a player). Each missing material shows what it costs, with the total for the current step and for the whole shopping list.
- Prices come from your own Auction House searches, from Gold Rush when it is installed, or from Auctionator or TSM. The tooltip shows the price of one unit, its source and its age. Materials sold by a merchant are left out.
- New setting to hide the prices.
- Fix: some texts of the window could still stay empty at the first opening. The fonts are now redrawn each time the window opens.

Français :
- Nouveau : prix des composants à l'hôtel des ventes (idée d'un joueur). Chaque composant qui manque affiche son coût, avec le total pour l'étape en cours et pour toute la liste de courses.
- Les prix viennent de tes recherches à l'hôtel des ventes, de Gold Rush s'il est installé, ou d'Auctionator ou TSM. L'infobulle montre le prix d'une unité, sa source et son âge. Les composants vendus par un marchand sont laissés de côté.
- Nouveau réglage pour masquer les prix.
- Correction : certains textes de la fenêtre pouvaient encore rester vides à la première ouverture. Les polices sont maintenant redessinées à chaque ouverture de la fenêtre.

## 1.4.2

- Fix: some texts of the window still stayed empty the first time it opened after launching the game. The window now switches its texts to the game's font for an instant and back to its own font, which makes the game draw them (tested in game).
- Fix: the "Camp objects" and "Reputations" titles of the Camp tab now show.

## 1.4.1

- Fix: the first time you opened the window after logging in, some of its texts could stay empty until a /reload. The window's fonts now load as soon as you log in, and its texts are written again once the fonts are ready.

## 1.4.0

- New **Camp** tab: the camp objects of the profession, whether you know each one, where to learn it and its materials: First Aid Kit (trainer, skill 20), Toxin Study (blueprint from Commander Springvale, Shadowfang Keep, skill 140) and Plague Doctor's Laboratory (blueprint from Doctor Theolen Krastinov, Scholomance, skill 300).
- Reputations in the Camp tab: every reputation your recipes ask for, your standing, how much you still need for the highest standing asked, and how to gain it (repeatable turn-ins with the items and how many, quests and zones).
- Recipes sold against a reputation now show how much reputation you still need, or "reached".
- The reputation each reputation recipe asks for (Timbermaw Hold, Argent Dawn, Thorium Brotherhood, Zandalar Tribe, Cenarion Circle, Nightclaw Druids, Earthen Ring, Kirin Tor, Barkskin Burrow) is now shown, from Wowhead's WoW Forever database.
- Shorter tab names (Step, Shopping) so the four tabs fit.

## 1.3.5

- Artisan rank reminder: Triage needs 225/225 First Aid; the doctor (Doctor Gustaf VanHowzen in Theramore, Doctor Gregory Victor in Hammerfall) then teaches the bandages at 240, 260 and 290, as Wowhead's First Aid guide for Forever now confirms (5 December 2026).
- Only one player at a time can do Triage on Forever: if the doctor offers nothing, wait a few minutes. The Trauma quest (Nissa Firestone, Arnok) is only an introduction and is not needed.

## 1.3.4

- French client: the names WoW Forever added since Classic (vendors, trainers, monsters and quests) are now in French too, from Wowhead's French WoW Forever pages.

## 1.3.3

- French client: the names of vendors, trainers, monsters, quests and containers are now in French ("Morag le tavernier", "Commandant Printeval"). Names WoW Forever added since Classic stay in English for now.

## 1.3.2

- Step tab: "To get: Manual: ..." instead of "Recipe to get: Manual: ...".
- The skill bar text now has a soft shadow instead of a thick outline: cleaner and still readable over the filled bar.
- The window now sits above the game's unit frames and other buttons, which no longer show through it.
- Shopping list: the "Hide ready" button is hidden while the profession isn't learned.

## 1.3.1

- The bandage button now sits below the addon windows, so it no longer covers the bottom of a window opened over it.
- Zone names no longer show the English name in brackets after the French one ("Gangrebois (Felwood)"), and Thunder Bluff is written in French on a French client.
- The skill bar text is outlined, so it stays readable over the filled part of the bar.
- Shorter source line at the bottom of the window, so it no longer runs into the border.
- Counts now read "3 / 20" in French, with no more "1 objets".

## 1.3.0

- New look, "Emergency": dark monitor screen with fine lines, a red glow and teal accents, so the window can be recognised at a glance.
- New fonts: Rajdhani for titles and text (SIL Open Font License, in Media\Fonts). If the game can't load them, it keeps its own font.

## 1.2.0

- Bandage button: right click now bandages your target (a friendly player or your pet). Left click still bandages you.

## 1.1.1

- Fix: moving the bandage button with Shift + drag no longer uses a bandage. A click with Shift held now does nothing.

## 1.1.0

- New **bandage button**: uses your best bandage in one click (the best one in your bags that your First Aid skill allows), shows how many you have left and the seconds left on Recently Bandaged. Shift + drag to move it, `/faid bandage` to show or hide it, and a checkbox in the settings. The game only lets addons change the bandage out of combat, so a new bandage is picked when the fight ends.
- **Recipes tab**: every recipe now lists its materials, and where to get each one: Herbalism zones, monsters with their zone and level, vendors of your faction (drinks, herbs), trade or general supplies vendors, Skinning, or other First Aid crafts.

## 1.0.5

- Fix: closing the profession window no longer brings back a window it had hidden on another profession tab. Closing the profession window now closes the assistants with it, including one you had opened with the minimap button.

## 1.0.4

- Fix: a window opened with the minimap button no longer stays on screen when the profession window shows another profession, so the assistants no longer stack. It comes back on its own profession tab, and when the profession window closes.

## 1.0.3

- Fix: item names no longer stay on "Loading..." for items your character has never seen. The addon now also listens to the game's other item-data event and retries by itself for a few seconds.

## 1.0.2

- Fix: once you have moved the window, it now opens where you left it, also when it opens by itself with the profession window or when you switch profession tabs. `/faid reset` puts it back next to the profession window.

## 1.0.1

- Fix: when you switch profession with the tabs of the profession window, the window now follows: it opens for First Aid and closes for any other profession, so the assistants no longer stack on top of each other.
- Fix: the shopping list no longer says "Nothing left" when the profession is not learned yet.

## 1.0.0

- First release for WoW Forever (interface 16001).
- First Aid route from 1 to 300, from Wowhead's leveling guide (November 2026).
- Current step, crafts left and cloth with bag and bank counts.
- Where to get each recipe of the route (trainer, manual and its vendor for your faction, Triage doctor).
- Recipes tab: the 30 First Aid recipes of WoW Forever with where to learn each one (trainer, vendor, monster, quest).
- Next rank reminder: Journeyman, the Expert book and its vendor, the Artisan quest Triage.
- Shopping list from your skill to 300.
- Opens automatically next to the First Aid window (can be turned off).
- Minimap button and settings page in Options > AddOns.
- English and French.

---

# Journal des modifications

## 1.3.5

- Rappel du rang Artisan : Triage demande 225/225 en Secourisme ; le docteur (Docteur Gustaf VanHowzen à Theramore, Docteur Gregory Victor à Trépas-d'Orgrim) apprend ensuite les bandages à 240, 260 et 290, comme le confirme maintenant le guide Secourisme de Wowhead pour Forever (5 décembre 2026).
- Un seul joueur à la fois peut faire Triage sur Forever : si le docteur ne te propose rien, attends quelques minutes. La quête Trauma (Nissa Firestone, Arnok) n'est qu'une introduction, pas obligatoire.

## 1.3.2

- Onglet Étape : « À obtenir : Manuel : ... » au lieu de « Recette à obtenir : Manuel : ... ».
- Le texte de la barre de compétence a maintenant une ombre légère au lieu d'un contour épais : plus net, toujours lisible sur la barre remplie.
- La fenêtre passe au-dessus des cadres de personnage du jeu et des autres boutons, qui ne s'affichent plus par-dessus.
- Liste de courses : le bouton « Masquer prêts » est caché tant que le métier n'est pas appris.

## 1.3.1

- Le bouton bandage passe sous les fenêtres des addons : il ne cache plus le bas d'une fenêtre ouverte par-dessus.
- Les noms de zone n'affichent plus le nom anglais entre parenthèses (« Gangrebois (Felwood) »), et Thunder Bluff s'écrit Les Pitons-du-Tonnerre sur un client français.
- Le texte de la barre de compétence est entouré d'un contour : il reste lisible sur la partie remplie de la barre.
- Ligne de source plus courte en bas de la fenêtre : elle ne déborde plus sur la bordure.
- Les compteurs s'écrivent « 3 / 20 » : plus de « 1 objets ».

## 1.3.0

- Nouvelle apparence, « Urgences » : écran de moniteur sombre avec de fines lignes, une lueur rouge et des touches turquoise, pour reconnaître la fenêtre au premier coup d'œil.
- Nouvelles polices : Rajdhani pour les titres et le texte (licence SIL Open Font License, dans Media\Fonts). Si le jeu ne peut pas les charger, il garde sa propre police.

## 1.2.0

- Bouton bandage : le clic droit bande maintenant ta cible (un joueur ami ou ton familier). Le clic gauche te bande toujours.

## 1.1.1

- Correction : déplacer le bouton bandage avec Maj + glisser n'utilise plus de bandage. Un clic avec Maj enfoncé ne fait plus rien.

## 1.1.0

- Nouveau **bouton bandage** : il utilise ton meilleur bandage en un clic (le meilleur de tes sacs que ta compétence de Secourisme permet d'utiliser), affiche combien il t'en reste et les secondes restantes de « Récemment bandé ». Maj + glisser pour le déplacer, `/secours bandage` pour l'afficher ou le cacher, et une case dans les réglages. Le jeu ne laisse les addons changer de bandage qu'hors combat : le nouveau bandage est choisi à la fin du combat.
- **Onglet Recettes** : chaque recette affiche maintenant ses composants et où trouver chacun : zones d'Herboristerie, monstres avec leur zone et leur niveau, vendeurs de ta faction (boissons, herbes), marchands de fournitures de métier ou générales, Dépeçage, ou autres fabrications de Secourisme.

## 1.0.5

- Correction : fermer la fenêtre de métier ne fait plus réapparaître une fenêtre qu'elle avait cachée sur l'onglet d'un autre métier. Fermer la fenêtre de métier ferme maintenant les assistants avec elle, même celui que tu avais ouvert avec le bouton de la minicarte.

## 1.0.4

- Correction : une fenêtre ouverte avec le bouton de la minicarte ne reste plus à l'écran quand la fenêtre de métier affiche un autre métier, les assistants ne s'empilent plus. Elle revient sur l'onglet de son métier, et quand la fenêtre de métier se ferme.

## 1.0.3

- Correction : les noms d'objets ne restent plus bloqués sur « Chargement... » pour les objets que ton personnage n'a jamais vus. L'addon écoute maintenant aussi l'autre événement du jeu qui annonce les données d'objet, et réessaie tout seul pendant quelques secondes.

## 1.0.2

- Correction : une fois que tu as déplacé la fenêtre, elle s'ouvre maintenant là où tu l'as laissée, aussi quand elle s'ouvre toute seule avec la fenêtre de métier ou quand tu changes d'onglet de métier. `/secours reset` la remet à côté de la fenêtre de métier.

## 1.0.1

- Correction : quand tu changes de métier avec les onglets de la fenêtre de métier, la fenêtre suit maintenant : elle s'ouvre pour le Secourisme et se ferme pour tout autre métier, les assistants ne s'empilent plus les uns sur les autres.
- Correction : la liste de courses n'affiche plus « Plus rien » quand le métier n'est pas encore appris.

## 1.0.0

- Première version pour WoW Forever (interface 16001).
- Route de Secourisme de 1 à 300, d'après le guide de montée de Wowhead (novembre 2026).
- Étape actuelle, fabrications restantes et tissu avec le compte des sacs et de la banque.
- Où obtenir chaque recette de la route (maître, manuel et son vendeur pour ta faction, docteur de la quête Triage).
- Onglet Recettes : les 30 recettes de Secourisme de WoW Forever, avec où apprendre chacune (maître, vendeur, monstre, quête).
- Rappel du rang suivant : Compagnon, le livre Expert et son vendeur, la quête Artisan « Triage ».
- Liste de courses de ta compétence jusqu'à 300.
- S'ouvre automatiquement à côté de la fenêtre de Secourisme (désactivable).
- Bouton de la minicarte et page de réglages dans Options > AddOns.
- Français et anglais.
