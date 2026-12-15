# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ | Valeur |
|---|---|
| Étudiant 1 : nom, prénom |RAJERY Karl Michaël Théodore |
| Étudiant 1 : numéro étudiant |ETU004720 |
| Étudiant 1 : user Git |karlrajery |
| Étudiant 2 : nom, prénom |RANDRIANARISOA ANDRIAMPANIRY Amboara Manuel |
| Étudiant 2 : numéro étudiant |ETU004755 |
| Étudiant 2 : user Git |AmboaraMANUEL  |
| SGBD choisi (MySQL ou PostgreSQL) | MySQl |
| Lien du dépôt Git | https://github.com/AmboaraMANUEL/TP-Preparation-Exam-PHP-Flight-MVC|
| Date de dernière mise à jour | |

## Avancement global

| Partie | Progression (cases cochées / total) |
|---|---|
| 0. Préparation | 4/ 6 |
| 1. Conception de la base | 7 / 8 |
| 2. Jeu de données de test |6/ 6 |
| 3. Saisie des tournées |3 / 5 |
| 4. Requêtes : bénéfices et rentabilité |6 / 6 |
| 5. Pannes et disponibilité | / 5 |
| 6. Salaire des livreurs | / 7 |
| 7. Application web (Flight MVC) | / 7 |
| 8. Finalisation | / 5 |

---

## 0. Préparation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Dépôt Git créé et partagé avec l'enseignant | | À faire | |
| [X] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée | Karl | Fait | |
| [X] | Structure MVC en place (`controllers`, `models`, `views`, `config`) | Karl | Fait | |
| [x] | Connexion à la base configurée et testée |Amboara | Fait| |
| [x] | Répartition des tâches entre les deux membres du binôme | Amboara et Karl | Fait | N'est pas définitif , peu être modifié au cours du projet|
| [] | Lecture complète du sujet et liste des questions au besoin | | En Cours | |

## 1. Conception de la base de données

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) |Amboara| Fait | |
| [x] | Modèle conceptuel de données (MCD) dessiné |Amboara| Fait | generation de l image par gemini |
| [X] | Modèle logique de données (MLD) rédigé |Karl| Fait | |
| [X] | Tables de référence : motos, livreurs, dépôts, zones de livraison |Karl| Fait | |
| [X] | Distance en km définie par couple (dépôt de départ, zone de livraison) |Karl| Fait | |
| [X] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone | Karl | Fait | |
| [X] | Table des pannes de moto (date de début, date de fin) |Karl | Fait | |
| [ ] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés) |Karl| À faire | |

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Script `insert_data.sql` créé |Amboara| Fait | |
| [x] | Au moins 4 motos et 4 livreurs |Amboara | Fait | |
| [x] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances |Amboara| Fait | |
| [x] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour |Amboara| Fait | |
| [x] | Cas particuliers présents : un livreur sur deux motos à deux jours différents |Amboara| Fait | |
| [x] | Pannes insérées, dont une qui chevauche deux mois |Amboara| Fait | |

## 3. Saisie des tournées

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [X] | Formulaire de saisie : date et heure de début |Amboara| À faire | |
| [ ] | Formulaire de saisie : date et heure de fin |Amboara| À faire | |
| [X] | Formulaire de saisie : montant de la recette (frais de livraison encaissés) |Amboara| À faire | |
| [X] | Formulaire de saisie : montant du carburant |Amboara| À faire | |
| [ ] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début |Amboara| À faire | |

## 4. Requêtes : bénéfices et rentabilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [X] | 1. Liste par jour des motos et du livreur correspondant |Karl | Fait | |
| [X] | 1.a Colonne « kilomètres effectués » |Karl| Fait | |
| [X] | 1.b Colonne « montant recette » |Karl| Fait | |
| [X] | 1.c Colonne « montant carburant » |Karl| Fait | |
| [X] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant |Karl| Fait | |
| [X] | 3. Total du montant bénéfice par jour |Karl| Fait | |
| [X] | 4. Tournées les plus rentables par jour |Karl| Fait | |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie d'une période de panne pour une moto |Amboara| À faire | |
| [ ] | 1. Motos disponibles à une date donnée (non en panne à cette date) |Amboara| À faire | |
| [ ] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) |Amboara| À faire | |
| [ ] | Cas testé : panne à cheval sur deux mois |Amboara| À faire | |
| [ ] | Résultats vérifiés à la main sur un exemple |Amboara| À faire | |

## 6. Salaire des livreurs

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie du versement minimum par moto |Amboara| À faire | |
| [ ] | Versement du jour = total des recettes de la moto pour la journée |Amboara| À faire | |
| [ ] | Règle : 25 % du versement si versement ≥ minimum |Amboara| À faire | |
| [ ] | Règle : 8 % du versement si versement < minimum |Amboara| À faire | |
| [ ] | Pourcentages (25 % et 8 %) modifiables depuis l'application |Amboara| À faire | |
| [ ] | Affichage du salaire journalier de chaque livreur |Amboara| À faire | |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés |Amboara| À faire | |

Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.

## 7. Application web (Flight MVC)

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Routes définies et documentées |Amboara| À faire | |
| [ ] | Page liste journalière motos / livreurs (requête 1) |Amboara| À faire | |
| [ ] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) |Amboara| À faire | |
| [ ] | Page des tournées les plus rentables par jour (requête 4) |Amboara| À faire | |
| [ ] | Pages pannes : saisie, motos disponibles, taux de pannes |Amboara| À faire | |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages |Amboara| À faire | |
| [ ] | Navigation entre les pages (menu) |Amboara| À faire | |

## 8. Finalisation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Application testée de bout en bout avec le jeu de données |Amboara| À faire | |
| [ ] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` |Amboara| À faire | |
| [ ] | `README.md` : installation, identifiants de test, répartition du travail |Amboara| À faire | |
| [ ] | Dernier commit poussé avant l'heure limite |Amboara| À faire | |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes |Amboara| À faire | |

---

## Journal de bord 

| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
|---|---|---|---|
|14/12/2026|Preparation||Conception de la base|
| | | | |
| | | | |


