# EduDrive Manager

Plateforme de gestion d'auto-école et suivi de conduite.

- Backend : Spring Boot + PostgreSQL (`backend/`)
- Mobile : Flutter & Dart (`mobile/`)
- Docs : cahier des charges, UML, API, rapport (`docs/`)
- Soutenance : `presentation/`

Répartition du travail : voir `docs/REPARTITION.md`

## Équipe
- Membre 1 : Bouazzaoui Salma
- Membre 2 : Haitam Belarche
- Membre 3 : Anas Benabbou
- Membre 4 : Anas Charbil
---

## Méthode de travail avec Git

### Règles
1. **Personne ne travaille ni ne pousse directement sur `main`.**
2. Chaque membre travaille sur **sa propre branche** (voir `docs/REPARTITION.md`).
3. Chaque membre modifie **uniquement ses dossiers**, pour éviter les conflits.
4. On fait un **commit petit et fréquent** (au moins un par jour de travail).
5. Le travail arrive dans `main` uniquement par **Pull Request**, relue par un autre membre.

### Étape 1 : récupérer le projet (une seule fois)
1. Accepter l'invitation GitHub reçue par email.
2. VS Code → `Ctrl+Shift+P` → **Git: Clone** → coller l'URL du dépôt → choisir un dossier.
3. Ouvrir le dossier cloné dans VS Code.

### Étape 2 : créer sa branche (une seule fois)
1. Cliquer sur le nom de la branche en bas à gauche de VS Code (`main`).
2. Choisir **Create new branch...**
3. Donner le nom indiqué dans `docs/REPARTITION.md`, par exemple `feature/membre2-reservation-forfaits`.
4. Vérifier que le nom de la branche en bas à gauche a changé.

### Étape 3 : travailler et enregistrer (chaque jour)
1. Écrire le code dans **ses dossiers uniquement**.
2. Sauvegarder les fichiers (**File → Save All**).
3. Ouvrir **Source Control** (icône à gauche).
4. Cliquer sur **+** à côté de *Changes* pour sélectionner les fichiers.
5. Écrire un message clair, par exemple `feat: ajout de la réservation de leçon`.
6. Cliquer sur **Commit**.
7. Cliquer sur **Publish Branch** (la première fois) puis **Sync Changes** (les fois suivantes).

Messages de commit :
- `feat: ...` : nouvelle fonctionnalité
- `fix: ...` : correction d'un bug
- `docs: ...` : documentation
- `chore: ...` : organisation, configuration

### Étape 4 : récupérer le travail des autres (chaque matin)
1. Passer sur `main` (nom de la branche en bas à gauche → `main`).
2. Cliquer sur **Sync Changes** pour récupérer les nouveautés.
3. Revenir sur sa branche.
4. `Ctrl+Shift+P` → **Git: Merge Branch...** → choisir `main`.
5. S'il y a un conflit, VS Code l'affiche : choisir **Accept Current**, **Accept Incoming** ou **Accept Both**, sauvegarder, puis faire un commit.

### Étape 5 : fusionner dans `main` (quand une fonctionnalité est terminée)
1. Sur GitHub, ouvrir l'onglet **Pull requests** → **New pull request**.
2. Choisir : base `main`, compare `sa branche`.
3. Écrire un titre et une courte description de ce qui a été fait.
4. Demander à un autre membre de relire (**Reviewers**).
5. Après validation, cliquer sur **Merge pull request**.
6. Tous les membres récupèrent ensuite `main` (étape 4).

### Ce qu'il ne faut JAMAIS faire
- Pousser directement sur `main`.
- Modifier les dossiers d'un autre membre sans le prévenir.
- Envoyer des mots de passe, clés ou fichiers `.env` (ils sont dans `.gitignore`).
- Faire un commit énorme avec toute la semaine de travail.

### En cas de problème
- Ne pas supprimer le dossier ni recloner : demander de l'aide au groupe.
- Copier le message d'erreur complet avant de demander.

---

## Ordre de démarrage
1. Membre 1 : crée le squelette Spring Boot dans `backend/` et le squelette Flutter dans `mobile/`, puis fusionne par Pull Request.
2. Tous : récupèrent `main`, puis commencent leurs modules sur leur branche.
3. Tous ensemble : diagrammes UML et modèle de données dans `docs/uml`.
