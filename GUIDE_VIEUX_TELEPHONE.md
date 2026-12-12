# Bot Afree sur un ancien téléphone (Android 7 à 10)

Pour les téléphones **sans « Débogage sans fil »** (Android 10 ou plus ancien).
Il faut un **ordinateur Windows** avec ADB (voir partie **0**) et un
**câble USB** : à l'installation, puis **après chaque redémarrage** du téléphone.

Pas d'ordinateur ? Utiliser plutôt la version AutoX.js : voir `GUIDE_AUTOXJS.md`.

---

## 0. Préparer l'ordinateur Windows (une seule fois)

1. Télécharger **SDK Platform-Tools pour Windows** (outil officiel de Google, gratuit) :
   https://developer.android.com/tools/releases/platform-tools
   (bouton « Download SDK Platform-Tools for Windows », accepter les conditions).
2. Ouvrir le fichier `.zip` téléchargé et **extraire** son contenu dans `C:\`.
   Il doit exister ensuite : **`C:\platform-tools\adb.exe`**.
3. Vérifier : ouvrir l'**Invite de commandes** (touche Windows, taper `cmd`) et taper :
   ```
   C:\platform-tools\adb.exe version
   ```
   Une ligne « Android Debug Bridge version ... » doit s'afficher.

Si plus tard `adb.exe devices` n'affiche **aucun téléphone** alors qu'il est
branché : essayer un autre câble (certains câbles ne font que charger), puis
installer le pilote USB du fabricant du téléphone (Samsung, Tecno, Xiaomi...).

---

## A. Installation (une seule fois)

1. **Installer les applis** depuis **F-Droid** (https://f-droid.org) :
   **Termux**, **Termux:Widget** et **Termux:API**.
   ⚠️ Pas Termux du Play Store : cette version ne fonctionne plus.

2. **Vérifier le téléphone** : ouvrir Termux et taper :
   ```
   uname -m
   ```
   Il faut voir **`aarch64`**. Sinon (`armv7l`, `armv8l`), le téléphone est en
   32 bits : le bot ne peut pas tourner dessus, utiliser la version AutoX.js.

3. **Activer les options pour les développeurs** :
   Paramètres > À propos du téléphone > appuyer **7 fois** sur « Numéro de build ».
   Puis Options pour les développeurs > **Débogage USB** : activer.

4. **Installer le bot** : dans Termux, copier-coller ces lignes (Entrée après chacune) :
   ```
   pkg install -y git
   git clone https://github.com/Antsatianafifa/dona-kely ~/bot-afree
   bash ~/bot-afree/installer.sh
   ```
   À l'étape **4/4**, il reconnaît un ancien téléphone : pas d'association à
   faire, il affiche les consignes de la partie **B**.

5. **Ajouter le bouton** : appui long sur l'écran d'accueil > Widgets >
   **Termux:Widget** > le poser. Le bouton **« Bot Afree »** apparaît dedans.

6. **Batterie** : Paramètres > Applis > **Termux** > Batterie > **Non restreint**,
   sinon Android peut arrêter le bot.

---

## B. Ouvrir la connexion (après l'installation, puis à chaque redémarrage)

1. Brancher le téléphone à l'ordinateur en **USB**.

2. Sur l'ordinateur, dans un terminal :
   ```
   C:\platform-tools\adb.exe devices
   ```
   - Si c'est **`unauthorized`** : sur le téléphone, cocher **« Toujours autoriser
     depuis cet ordinateur »** puis **Autoriser**, et relancer la commande.
   - Il faut voir l'identifiant du téléphone suivi de **`device`**.

3. Toujours sur l'ordinateur :
   ```
   C:\platform-tools\adb.exe tcpip 5555
   ```
   Réponse attendue : `restarting in TCP mode port: 5555`.

4. **Débrancher** le câble.

---

## C. Lancer le bot

1. Appuyer sur le bouton **« Bot Afree »**
   (ou dans Termux : `bash ~/bot-afree/lancer.sh`).
2. **La première fois**, une fenêtre « **Autoriser le débogage ?** » s'affiche :
   cocher **Toujours autoriser** puis **OK**.
3. **La première fois**, coller le **token d'abonnement** reçu de
   l'administrateur (appui long dans Termux > Coller), puis Entrée.
   Il est mémorisé pour les fois suivantes.
4. **Afree s'ouvre toute seule** et le bot commence à liker.

Le Wi-Fi n'est pas nécessaire. Internet l'est, pour vérifier l'abonnement
(données mobiles OK).

**Pour arrêter** : ouvrir Termux et faire **Ctrl + C**
(ou dans la notification Termux : **Exit**).

---

## Conseils

- **Ne pas redémarrer ni éteindre le téléphone** : après un redémarrage, il
  faut revenir à l'ordinateur et refaire la partie **B**.
- Laisser **l'écran allumé** pendant que le bot tourne.
- Si le bouton « Bot Afree » ne fait rien : Paramètres > Applis > **Termux** >
  autoriser « **Superposition sur d'autres applis** ».

## En cas de problème

| Message | Solution |
|---|---|
| « Connexion fermée : le téléphone a sans doute redémarré » | Refaire la partie **B**, puis appuyer sur Entrée dans Termux. |
| `unauthorized` sur l'ordinateur | Accepter la fenêtre sur le téléphone (rebrancher le câble si elle n'apparaît pas). |
| `python: can't open file ... main.py` | Arrive une seule fois juste après une mise à jour : relancer le bot. |
| `CANNOT LINK EXECUTABLE` | Prévenir l'administrateur (envoyer une capture du message). |
