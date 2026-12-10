# Unity Base Template
Follow these steps to initialize Git LFS and commit the `.gitignore` file in your newly created Unity project.
## 1. New repo using this template

Create/clone your new repository in the `solo-fsw` or `solo-fsw-projects` organisation using this template:

```
git clone https://github.com/solo-fsw/PROJECT-NAME.git
cd PROJECT-NAME
```

```
git clone https://github.com/solo-fsw-projects/PROJECT-NAME.git
cd PROJECT-NAME
```
## 2. Run the setup script

Make sure GitLFS is installed in your system. To verify, see `Step 3`.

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

## 3. Verify Git LFS

Check that Git LFS is initialized:

```
git lfs install
git lfs track
```

Check the Git status:

```
git status
```

## 4. Track additional large files (optional)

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

## 5. Push your changes

Push your changes to GitHub:
```
git push
```

**You're all set!** Git LFS is initialized, `.gitignore` is committed, and your Unity project is ready for development.


> If you are lost, you may need to be in the [develop branch](../../tree/develop). For more information about using GitHub, see the [SOLO GitHub User Guide](https://solo-fsw-projects.github.io/).
