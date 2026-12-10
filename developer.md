# Checklist
Developer checklist:
 - [] Make [planner item](https://teams.microsoft.com/l/entity/com.microsoft.teamspace.tab.planner/mytasks?tenantId=ca2a7f76-dbd7-4ec0-9108-6b3d524fb7c8&webUrl=https%3A%2F%2Ftasks.teams.microsoft.com%2Fteamsui%2FpersonalApp%2Falltasklists&context=%7B%22subEntityId%22%3A%22%2Fv1%2Fplan%2Fk_irSZfcGEyQKPazf4Q0XZYAHZ1C%22%7D) and link to this repo.
 - [] Fill in the repo's [custom properties](./settings/custom-properties), if applicable.
 - [] Click the cogwheel on the About panel, remove unnecessary items and give the repo a good description.
 - [] Add relevant file types to the gitignore and see below for research data considerations.
 - [] If LFS will be necessary, see below.
 - [] Give [access](./settings/access) to the relevant collaborators, including e.g. SAs.
 - [] Write the READMEs.
 - [] Delete this developer file.

# Git Workflow
Use the `develop` branch--or feature subbranches--to develop the project, then squash-merge to main when appropriate (e.g. when data collection begins). Moreover, use (a simplified version of) [Git Flow](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow).

# Integrated Project Structure
Do not upload data files to the repo, unless necessary and GDPR-safe. 
NOTE: GDPR best practice is to store participant data outside version control systems. You could read from external configured path like:

```
Application.persistentDataPath
```

If kept inside the repo, it must be properly ignored and never committed. Follow the following structure for better GDPR compliance:

```
repo/
├── UnityProject/ 
├── ResearchData/
└── documentation/
```
The documentation folder can be used to keep manuals, instructions, etc.

# LFS
If you expect to have files larger than 50 MB, you must use [Git LFS](https://git-lfs.com/). Follow these steps to initialize Git LFS and commit the `.gitignore` file in your newly created Unity project.
#### 1. Run the setup script

Make sure GitLFS is installed in your system. To verify, see `Step 4`.
To make the setup script executable:

```
chmod +x scripts/setup-git.sh
```

Run the script:

```
./scripts/setup-git.sh
```

The script will automatically:
- Check whether Git LFS is installed.
- Initialize Git LFS.
- Display the configured Git LFS tracking patterns.
- Check whether `.gitignore` exists.
- Stage and commit `.gitignore` if it has changes.

#### 2. Verify Git LFS

Check that Git LFS is initialized:

```
git lfs install
git lfs track
```

Check the Git status:

```
git status
```

#### 3. Track additional large files (optional)

If you add large files that aren't covered by the default `.gitattributes`, you can explicitly track them.
For example:

```
git lfs track "Assets/Textures/LargeTexture.png"
```

Commit the updated tracking configuration:
```
git add .gitattributes
git commit -m "chore: configure Git LFS tracking"
```

#### 4. Push your changes

Push your changes to GitHub:
```
git push
```

**You're all set!** Git LFS is initialized, `.gitignore` is committed, and your Unity project is ready for development.

# Credentials
Make sure to keep any secure information in the `Confidential` folder. It is a good practice to keep APIkeys in .env files or system environment variables. That way, APIkeys are stay on your local machine.