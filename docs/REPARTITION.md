# Répartition du travail

Chaque membre travaille uniquement dans ses dossiers (backend et mobile) pour éviter les conflits Git.

## Membre 1 — Authentification et Administration
- Dossiers : backend `auth`, `admin`, `common` ; mobile `features/auth`, `features/admin`, `core`
- Inscription, login JWT, OTP, mot de passe oublié, biométrie, OAuth
- 2FA admin, RBAC, activation/désactivation des comptes
- Journal d'audit, détection de comportements suspects
- Rapports (PDF/CSV), dashboard, statistiques, heatmap
- Configuration de l'auto-école, référentiel de compétences
- Squelettes Spring Boot et Flutter (navigation par rôle)
- Branche : feature/membre1-auth-admin

## Membre 2 — Réservation et Forfaits (espace élève)
- Dossiers : backend `lesson`, `plan` ; mobile `features/student`, `features/lesson`, `features/plan`
- Accueil, profil et tableau de bord de l'élève
- Créneaux, réservation / report / annulation, politique d'annulation
- Vérification des conflits (moniteur, véhicule, élève)
- Cycle de vie d'une leçon (pattern State)
- Forfaits : solde d'heures, historique, alertes, relances
- Planification intelligente, liste d'attente, créneaux flash
- Export ICS, temps réel (WebSocket)
- Branche : feature/membre2-reservation-forfaits

## Membre 3 — Moniteur et Évaluation
- Dossiers : backend `instructor`, `evaluation` ; mobile `features/instructor`, `features/evaluation`
- Planning moniteur, disponibilités, congés
- Démarrage/arrêt de leçon, no-show, QR code, kilométrage, GPS, rejeu de trajet
- Évaluation des compétences (0 à 4), livret, radar de progression
- Examens blancs (QCM), banque de questions
- Score de préparation, gamification
- PDF du livret et des comptes rendus
- Mode hors-ligne et synchronisation
- Branche : feature/membre3-moniteur-evaluation

## Membre 4 — Secrétaire, Flotte et Notifications
- Dossiers : backend `student`, `fleet`, `notification` ; mobile `features/secretary`, `features/fleet`, `features/notification`
- Inscription des élèves, dossiers administratifs, moniteur référent
- Arbitrage du planning, affectation des véhicules
- Sessions d'examen pratique, messagerie interne, annonces
- Flotte : véhicules, entretiens, contrôles techniques, assurances
- Incidents, maintenance prédictive
- Notifications push, rappels 8h/1h, météo, bouton d'urgence
- Branche : feature/membre4-secretaire-flotte

## Travail commun
- Diagrammes de cas d'utilisation et de classes (`docs/uml`)
- Jeu de données de démonstration (chacun fournit ses données)
- Documentation, vidéo de démonstration, présentation de soutenance