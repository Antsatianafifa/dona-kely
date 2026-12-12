# Bot Afree

Bot qui like automatiquement les publications sur Afree.
Un **token d'abonnement** est nécessaire : demande-le à l'administrateur.

## Installation sur le téléphone

Deux possibilités, choisis-en une :

| | AutoX.js (recommandé) | Termux |
|---|---|---|
| Wi-Fi nécessaire | Non (données mobiles OK) | Quelques secondes après chaque redémarrage du téléphone |
| Mise à jour | Retélécharger le fichier | Automatique |
| Guide | [GUIDE_AUTOXJS.md](GUIDE_AUTOXJS.md) | [GUIDE_TERMUX.md](GUIDE_TERMUX.md) |

**Téléphone Android 10 ou plus ancien** (pas de « Débogage sans fil ») avec
Termux : il faut un ordinateur Windows et un câble USB. Suivre
[GUIDE_VIEUX_TELEPHONE.md](GUIDE_VIEUX_TELEPHONE.md), en commençant par la
**partie 0** (installer ADB sur l'ordinateur).

### Termux en bref

```
pkg install -y git
git clone https://github.com/Antsatianafifa/dona-kely ~/bot-afree
bash ~/bot-afree/installer.sh
```
Puis lancer avec le bouton **Bot Afree** ou `bash ~/bot-afree/lancer.sh`.

### AutoX.js en bref

Installer AutoX.js, puis télécharger
[autoxjs/bot_afree.js](https://raw.githubusercontent.com/Antsatianafifa/dona-kely/main/autoxjs/bot_afree.js)
et l'ouvrir avec AutoX.js.

---

*Administration des abonnements : voir [GUIDE_SERVEUR.md](GUIDE_SERVEUR.md).*
