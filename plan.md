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