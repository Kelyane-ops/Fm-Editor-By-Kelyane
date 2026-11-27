# Guide Git — Fm Editor By Kelyane

## 🎯 Objectif
Garder tes modifications (branding, liens, nom) quand le repo original se met à jour.

---

## 1. Initialisation (une seule fois)

```bash
cd C:\Users\kzegr\SquadEditor

# 1. Créer le repo local
git init

# 2. Premier commit = ton état actuel (branding Kelyane)
git add .
git commit -m "Fm Editor By Kelyane - branding + liens perso"

# 3. Ajouter le repo original comme "upstream" (source des maj)
git remote add upstream https://github.com/yunusemreyilmaz93-pixel/SquadEditor.git
```

---

## 2. Récupérer les mises à jour originales (quand tu veux)

```bash
cd C:\Users\kzegr\SquadEditor

# 1. Télécharger leurs nouveaux commits (sans toucher à ton code)
git fetch upstream

# 2. Voir ce qui a changé (optionnel)
git log --oneline HEAD..upstream/main

# 3. Appliquer LEURS commits PUIS remettre TES commits par-dessus
git rebase upstream/main
```

### Si conflit (rare sur du branding) :
```
CONFLICT (content): Merge conflict in SettingsWindow.cs
```
→ Git t'ouvre le fichier avec `<<<<<<< HEAD` (tes modifs) et `>>>>>>> upstream/main` (les leurs)
→ Tu choisis ce qui reste, puis :
```bash
git add SettingsWindow.cs
git rebase --continue
```

---

## 3. Pousser sur ton propre GitHub (optionnel)

Si tu veux un backup en ligne / partager ton fork :

```bash
# 1. Créer un repo vide sur GitHub (ex: tonuser/FmEditor-Kelyane)
# 2. Lier ton local à ton GitHub
git remote add origin https://github.com/TON_USER/FmEditor-Kelyane.git

# 3. Pousser
git push -u origin main
```

---

## 4. Workflow récapitulatif

| Action | Commande |
|--------|----------|
| Voir l'état | `git status` |
| Voir l'historique | `git log --oneline -10` |
| Voir tes modifs non commitées | `git diff` |
| Nouveau commit (après modif code) | `git add . && git commit -m "description"` |
| Maj depuis l'original | `git fetch upstream && git rebase upstream/main` |
| Pousser sur ton GitHub | `git push` |

---

## 5. Ce que tes commits contiennent (à ne pas perdre)

- `AssemblyInfo.cs` → Company="Kelyane", Product="Fm Editor By Kelyane"
- `SquadEditor.csproj` → AssemblyName="Fm Editor By Kelyane"
- `EditorWindow.xaml` → Titre fenêtre + top-bar "Fm Editor By Kelyane"
- `EditorWindow.xaml.cs` → Title = "Fm Editor By Kelyane"
- `SettingsWindow.cs` → Onglet About : titre, description, développeur "Kelyane", liens X/Instagram
- Tous les fichiers du projet (code source complet)

---

## ⚠️ Notes importantes

- **Ne fais JAMAIS** `git pull upstream main` (merge = historique mélangé, galère)
- **Utilise TOUJOURS** `git rebase upstream/main` (tes commits restent au-dessus)
- Tes modifs de branding sont dans des fichiers **peu touchés par l'original** → conflits quasi inexistants
- Le dossier `publish/` et `bin/` `obj/` sont ignorés (pas dans Git)

---

## 🔗 Liens utiles

- Repo original : https://github.com/yunusemreyilmaz93-pixel/SquadEditor
- Doc Git rebase : https://git-scm.com/book/fr/v2/Les-branches-Git-Rebaser