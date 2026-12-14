# TP - Redondance et Haute Disponibilite

## Auteur
DJAMEN Daniele Andrea Calix
Bachelor 2 - Administration Reseaux et Cybersecurite
IPSSI Lille

## Objectif
Mettre en place une infrastructure web hautement
disponible avec Debian 12, Nginx et Keepalived.

## Architecture reseau

- adm : 192.168.56.10 - Administration
- n1 : 192.168.56.11 - Serveur principal
- n2 : 192.168.56.12 - Serveur secondaire
- VIP : 192.168.56.200 - Adresse virtuelle

## Technologies utilisees

- Debian 12
- VirtualBox
- Nginx
- Keepalived
- VRRP
- SSH
- Git et GitHub
- PowerShell

## Fonctionnement

N1 possede une priorite VRRP de 150.
N2 possede une priorite VRRP de 100.

En cas de panne de Nginx sur N1,
sa priorite diminue de 150 a 90.

N2 devient MASTER et recupere la VIP.

Lorsque Nginx redemarre sur N1,
N1 reprend automatiquement la VIP.

## Tests realises

- Communication reseau : OK
- Connexion SSH : OK
- Acces HTTP : OK
- Acces via la VIP : OK
- Basculement vers N2 : OK
- Retour vers N1 : OK

## Resultats

Temps de basculement VRRP : environ 5 secondes.
Le RTO HTTP exact reste a confirmer.

## Difficultes rencontrees

Conflit probable avec le DHCP de VirtualBox.
Modification de la VIP de 192.168.56.100
vers 192.168.56.200.

Correction de l'avertissement Keepalived
avec enable_script_security.

## Securite

Les mots de passe VRRP sont masques
dans les configurations exportees.

## Conclusion

Cette infrastructure assure un basculement
automatique entre deux serveurs web
et ameliore la disponibilite du service.
