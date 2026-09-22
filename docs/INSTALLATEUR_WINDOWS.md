# Installateur Windows

## Ce que produit la CI

Deux artifacts Windows a chaque build :

- **BTCMinerFun-windows** : la version portable, un dossier a garder entier ;
- **BTCMinerFun-windows-installateur** : un seul fichier,
  `BTCMinerFun-Installation-<version>.exe`.

## Ce que fait l'installateur

- s'installe **sans droits administrateur**, dans le dossier Programmes de
  l'utilisateur : aucune fenetre UAC ;
- cree un raccourci dans le menu Demarrer, et sur le bureau si on le coche ;
- propose de lancer l'application a la fin ;
- apparait dans Parametres > Applications, d'ou il se desinstalle.

## Mises a jour

L'installateur porte un identifiant fixe (`AppId` dans
`tool/windows/installer.iss`). Une nouvelle version le reconnait et **remplace**
l'ancienne au lieu de s'installer a cote. Si l'application est ouverte, elle
est fermee avant le remplacement.

Les donnees - chaine Tibo, reglages, historique, portefeuille - sont stockees
hors du dossier d'installation. Une mise a jour ne les touche pas, une
desinstallation non plus.

**Ne jamais modifier l'AppId** : un nouvel identifiant ferait cohabiter deux
installations distinctes.

## Bibliotheques Visual C++

Les trois DLL d'execution Microsoft (`msvcp140`, `vcruntime140`,
`vcruntime140_1`) sont desormais jointes a cote de l'executable, dans la
version portable comme dans l'installateur. Sans elles, l'application refuse
de demarrer sur un PC ou le redistribuable Visual C++ n'a jamais ete installe.
C'est la methode recommandee par la documentation Flutter.

## SmartScreen

L'installateur n'est pas signe par un certificat commercial (plusieurs
centaines d'euros par an). Windows affiche donc un avertissement au premier
lancement : « Informations complementaires », puis « Executer quand meme ».

## Construction

La compilation utilise Inno Setup, gratuit, installe a la volee sur le runner
s'il n'y est pas deja. L'etape tourne en PowerShell et non en Bash : Git Bash
reecrit en chemins les arguments qui commencent par `/`, ce qui casserait les
options de ISCC.

Ce script n'a pas pu etre compile hors de la CI : aucun environnement Windows
n'etait disponible pour le tester. En cas d'echec, le journal de l'etape
« Construire l'installateur » donne la ligne exacte fautive.
