{\rtf1\ansi\ansicpg1252\cocoartf2908
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww37860\viewh20540\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 \
#!/usr/bin/env bash\
\
set -e\
\
echo "=================================="\
echo "   Git & Git LFS Initialization"\
echo "=================================="\
\
# Check Git repository\
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then\
    echo "Error: Not inside a Git repository."\
    exit 1\
fi\
\
# Check Git LFS installation\
echo ""\
echo "Checking Git LFS installation..."\
\
if ! command -v git-lfs >/dev/null 2>&1; then\
    echo "Git LFS is not installed."\
    echo "Install it from https://git-lfs.com/"\
    exit 1\
fi\
\
# Initialize Git LFS\
echo ""\
echo "Initializing Git LFS..."\
git lfs install\
\
echo "Configured Git LFS patterns:"\
git lfs track\
\
# Initialize .gitignore\
echo ""\
echo "Checking .gitignore..."\
\
if [ ! -f .gitignore ]; then\
    echo "Error: .gitignore not found in repository root."\
    exit 1\
fi\
\
# Stage only .gitignore\
git add .gitignore\
\
# Commit only if there are staged changes to .gitignore\
if ! git diff --cached --quiet -- .gitignore; then\
    echo "Committing .gitignore..."\
    git commit -m "chore: initialize gitignore"\
else\
    echo ".gitignore is already committed or unchanged."\
fi\
\
echo ""\
echo "=================================="\
echo "Git initialization completed!"\
echo "=================================="\
}