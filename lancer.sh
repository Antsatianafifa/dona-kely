#!/data/data/com.termux/files/usr/bin/bash
# Lance le bot Afree depuis Termux : connexion ADB, ouverture d'Afree, bot.
# Usage : bash lancer.sh   (ou le bouton « Bot Afree » de Termux:Widget)

cd "$(dirname "$(readlink -f "$0")")" || exit 1
ADRESSE="localhost:5555"

# Mise à jour auto (installé par git clone) : fetch + reset, car dona-kely est recréé à chaque push -f
if [ -d .git ]; then
    BRANCHE="$(git rev-parse --abbrev-ref HEAD 2>/dev/null)"  # main pour les clients ; autre branche pour un test
    [ -z "$BRANCHE" ] || [ "$BRANCHE" = "HEAD" ] && BRANCHE=main
    if git fetch -q origin "$BRANCHE" 2>/dev/null \
            && git reset -q --hard FETCH_HEAD 2>/dev/null; then
        echo "Bot à jour."
    else
        echo "⚠️ Mise à jour impossible (pas d'Internet ?) :"
        echo "   la version actuelle est utilisée."
    fi
fi

connecte() {
    adb connect "$1" 2>&1 | grep -q "connected to" \
        && adb -s "$1" get-state 2>/dev/null | grep -q "^device$"
}

adb start-server >/dev/null 2>&1

# Android 10 ou moins (SDK < 30) : pas de Débogage sans fil, le port 5555 s'ouvre
# depuis un ordinateur en USB (voir GUIDE_VIEUX_TELEPHONE.md).
SDK="$(getprop ro.build.version.sdk 2>/dev/null)"
if [ -n "$SDK" ] && [ "$SDK" -lt 30 ] && ! connecte "$ADRESSE"; then
    echo "Connexion fermée : le téléphone a sans doute redémarré."
    echo "1. Options pour les développeurs > Débogage USB : ACTIVER."
    echo "2. Brancher le téléphone à l'ordinateur en USB."
    echo "3. Sur l'ordinateur : C:\\platform-tools\\adb.exe tcpip 5555"
    echo "4. Débrancher le câble."
    echo "ADB pas encore installé sur l'ordinateur ? Guide, partie 0 :"
    echo "   https://github.com/Antsatianafifa/dona-kely/blob/main/GUIDE_VIEUX_TELEPHONE.md"
    read -r -p "Puis appuie sur Entrée ici..." _
    echo "Si une fenêtre « Autoriser le débogage ? » s'affiche : Toujours autoriser, puis OK."
    for _ in 1 2 3 4 5 6 7 8 9 10; do  # ~20 s : le temps d'accepter la fenêtre
        connecte "$ADRESSE" && break
        sleep 2
    done
    if ! connecte "$ADRESSE"; then
        echo "❌ Connexion impossible. Refais les étapes 2 à 4, puis relance le bot."
        echo "   Si une fenêtre « Autoriser le débogage ? » s'affiche : Toujours autoriser."
        read -r -p "Entrée pour fermer..." _
        exit 1
    fi
    echo "✅ Connecté."
fi

if ! connecte "$ADRESSE"; then
    echo "Première connexion depuis le démarrage du téléphone."
    echo "1. Wi-Fi allumé."
    echo "2. Paramètres > Options pour les développeurs > Débogage sans fil : ACTIVER."
    echo "3. Regarde « Adresse IP et port » : 192.168.x.x:PORT"
    read -r -p "PORT (chiffres après les « : ») : " PORT

    if ! connecte "localhost:$PORT"; then
        echo "❌ Connexion impossible. Vérifie le port, ou refais l'installation"
        echo "   (bash ~/bot-afree/installer.sh) si le téléphone n'est pas associé."
        read -r -p "Entrée pour fermer..." _
        exit 1
    fi

    # Port fixe ; il se ferme si le Wi-Fi est coupé (le bot le rouvre alors)
    adb -s "localhost:$PORT" tcpip 5555 >/dev/null
    for _ in 1 2 3 4 5; do
        sleep 2
        connecte "$ADRESSE" && break
    done
    if ! connecte "$ADRESSE"; then
        echo "❌ Connexion sur $ADRESSE impossible. Réessaie."
        read -r -p "Entrée pour fermer..." _
        exit 1
    fi
    echo "✅ Connecté. Garde le Wi-Fi connecté (Internet pas nécessaire)."
fi

termux-wake-lock 2>/dev/null
echo "Pour arrêter le bot : reviens dans Termux et fais Ctrl+C"
echo "(ou ferme la notification Termux)."
# Client : binaire compilé (dossier bot/) ; développeur : code source en Python.
if [ -x bot/bot-afree ]; then
    ./bot/bot-afree termux
else
    python main.py termux
fi
termux-wake-unlock 2>/dev/null
