# Inventaire

Application de contrôle physique des équipements : on scanne le code barre collé sur l’équipement, l’application dit s’il est dans la liste (avec son **N° de ligne** et sa **page** sur la feuille imprimée), et à la fin on exporte un fichier Excel avec le statut de chaque équipement.

- **Android** et **iPhone** (application installée, fonctionne sans internet)
- **Web** : https://weedyyyy.github.io/inventaire-scan/ (même application dans le navigateur)

La liste par défaut (123 équipements, fichier `www/default-list.js`) est intégrée par défaut : l’application est prête à scanner dès l’installation. On peut la remplacer en important un autre fichier Excel, et y revenir avec « Revenir à la liste par défaut ». Les scans ne sont pas envoyés sur internet, ils restent sur le téléphone.

## Utilisation

1. **Télécharger le modèle Excel** (bouton dans l’application), le remplir : une ligne par équipement, colonne **Code barre** obligatoire. Les colonnes `N°`, `Désignation`, `N° INV` et `Page` sont affichées après chaque scan. Toutes les autres colonnes sont conservées dans l’export.
   Un fichier d’inventaire existant marche aussi s’il a une colonne « Code barre » (les lignes de titre au-dessus et la ligne TOTAL sont ignorées).
2. **Importer une liste Excel** dans l’application.
3. **Scanner** : caméra, saisie au clavier ou lecteur de codes barres Bluetooth. Les zéros en tête sont ignorés (`002052` = `2052`).
   - vert : trouvé dans la liste, avec N° de ligne et page
   - orange : déjà scanné
   - rouge : **hors liste** (équipement présent mais absent de la liste)
4. **Exporter Excel** : feuilles *Inventaire* (statut Trouvé / Non trouvé de chaque ligne), *Hors liste* et *Résumé*.

Plusieurs téléphones : chacun fait **Sauvegarder**, puis **Importer / fusionner une sauvegarde** sur un seul téléphone avant d’exporter.

## Installer

Les applications sont construites automatiquement par GitHub Actions à chaque modification. Elles sont publiées dans **[Releases](../../releases/latest)**.

### Android
Sur le téléphone, ouvrez la page Releases, téléchargez `Inventaire.apk` et installez-le (autorisez l’installation depuis le navigateur si Android le demande).

### iPhone
Apple n’autorise l’installation qu’avec une signature Apple :
- **Sans compte payant** : installez `Inventaire-non-signe.ipa` depuis un PC avec [Sideloadly](https://sideloadly.io) et un identifiant Apple gratuit. L’application doit être réinstallée tous les 7 jours.
- **Avec un compte Apple Developer (99 $/an)** : distribution par TestFlight, sans limite de 7 jours. Il faut alors ajouter le certificat et le profil de signature dans les secrets du dépôt.

## Développement

- `www/index.html` : toute l’application (HTML, CSS, JavaScript, sans framework).
- `www/vendor/` : `xlsx.full.min.js` (SheetJS, lecture Excel, chargé seulement à l’import) et `capacitor.js`.
- Application mobile : [Capacitor](https://capacitorjs.com) 8. Scanner natif ML Kit (`@capacitor-mlkit/barcode-scanning`), fichiers (`@capacitor/filesystem`), partage (`@capacitor/share`).
- Les projets `android/` et `ios/` sont générés pendant la construction (`.github/workflows/apps.yml`, scripts dans `scripts/`).
- Signature Android : secrets `ANDROID_KEYSTORE_B64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`. Sans eux, l’APK est une version de test.
