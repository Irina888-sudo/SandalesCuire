# Planning du 19 décembre · 14h50–20h00
> Heure de Madagascar · 5 h 10 restantes, pauses incluses.
> Rien n'est fait. Le calcul est affiché (pas obligatoire de l'enregistrer).

## Choix du projet
- 2 classes (demandées par le prof) : `Immobilisation` (avec `calculAmortissement()` qui retourne `Amortissement[]`) et `Amortissement`.
- Prorata temporis en **jours**.
- 3 affichages : 1) saisie, 2) plan d'amortissement, 3) composé de plusieurs immobilisations.
- Le plan se **calcule**, il ne se stocke pas.

## Planning

- [X] **1. 14h50–15h05 · Base de données** *(15 min)*
  - [X ] Table `Immobilisation` : colonnes + PK (clé primaire).
  - [X ] `CREATE TABLE` en PostgreSQL.
  - [X ] Pas de table `Amortissement`.

- [ X] **2. 15h05–15h50 · Classes Java** *(45 min)*
  - X[ ] `Amortissement.java` : année, montant, cumulé, VNC.
  - [ X] `Immobilisation.java` : désignation, date, valeur, résiduelle, durée.
  - [X ] Déclarer `calculAmortissement()` qui retourne `Amortissement[]`.

- [X ] **3. 15h50–16h00 · Pause** *(10 min)*

- [X ] **4. 16h00–17h00 · Calcul des amortissements** *(1 h)*
  - [X ] Annuité de base : (acquisition − résiduelle) ÷ durée.
  - [X ] Prorata en jours pour la 1re année.
  - [X ] Cumulé et VNC (valeur nette comptable).
  - [X ] Dernière année : ajuster pour finir sur la valeur résiduelle.
  - [X ] Vérifier avec un exemple fait à la main.

- [X ] **5. 17h00–17h30 · Immobilisation composée** *(30 min)*
  - [ X] Liste de plusieurs `Immobilisation`.
  - [ X] Plan global : additionner les montants par année.

- [ X] **6. 17h30–17h40 · Pause** *(10 min)*

- [ X ] **7. 17h40–18h40 · Pages JSP** *(1 h)*
  - [  X] Page 1 : saisie.
  - [ X ] Page 2 : plan d'amortissement.
  - [  X] Page 3 : composition.

- [ X ] **8. 18h40–19h20 · Intégration** *(40 min)*
  - [  X] Relier les JSP aux classes Java.
  - [ X ] Compiler avec Ant, déployer sur WildFly si possible.

- [ ] **9. 19h20–20h00 · Tests** *(40 min)*
  - [ ] Une immobilisation simple.
  - [ ] Une composition de plusieurs immobilisations.
  - [ ] Vérifier calculs et totaux.

## Règle de priorité
Si tu prends du retard : coupe d'abord le visuel des JSP. Ne saute jamais la vérification du calcul. À 19h20, tu passes aux tests, même si ce n'est pas parfait.



# Plan 50 min : immobilisation composée

Règles : biens de même date, cochés, nommés. Plan = somme des plans de chaque bien.
Bloqué plus de 3 min ? Demander un indice.

## 00:00 - 00:05 | Préparer
- [ ] Vérifier la table `composition_detail`
- [ ] Vider les anciens essais :
```sql
WITH d AS (DELETE FROM composition_detail RETURNING idcompose)
DELETE FROM immobilisation WHERE idimmobilisation IN (SELECT idcompose FROM d);
```
- [ ] Créer 3 biens : 2 à la même date, 1 à une autre date

## 00:05 - 00:18 | `CompositionService.java`
Dossier : `socobis-ejb/src/java/immobilisation/`
- [ ] Refuser moins de 2 ids
- [ ] Ouvrir la connexion, `setAutoCommit(false)`
- [ ] Boucle : chercher le bien, vérifier la date, additionner valeur et résiduelle, garder la durée max
- [ ] `createObject` du composé
- [ ] Insérer les liens dans `composition_detail`
- [ ] `commit`, `rollback`, `close`

## 00:18 - 00:29 | `composition-saisie.jsp`
Dossier : `socobis-war/web/pages/immobilisation/`
- [ ] Formulaire GET : date + Chercher (avec `hidden` `but`)
- [ ] Liste des biens de cette date, ni composants ni composés
- [ ] Formulaire POST : cases `ids`, date cachée, nom, Composer

## 00:29 - 00:34 | `composition.jsp`
- [ ] Lire désignation, date, ids, utilisateur
- [ ] Appeler `composer(...)`
- [ ] Rediriger vers `composition-plan.jsp&id=...`
- [ ] Afficher l'erreur

## 00:34 - 00:42 | `composition-plan.jsp`
- [ ] Chercher les composants de l'id
- [ ] Les ajouter dans `Composition`
- [ ] `TreeMap` sur `planGlobal()` : montant, cumul, VNC
- [ ] `composition-liste.jsp` : lien vers ce plan

## 00:42 - 00:45 | Cacher les composants
- [ ] `immobilisation-saisie.jsp` : `pr.setAWhere(...)` avant `creerObjetPage`

## 00:45 - 00:50 | Tester et pousser
- [ ] Lancer `go.ps1`
- [ ] 2 biens cochés : composé créé, plan juste
- [ ] 1 seul bien coché : erreur affichée
- [ ] Composants cachés dans « Existant »
- [ ] Dernière VNC = valeur résiduelle
- [ ] `git add .` , `git commit -m "composition"` , `git push`