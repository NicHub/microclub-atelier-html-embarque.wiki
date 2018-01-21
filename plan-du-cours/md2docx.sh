#!/bin/bash

MD_FILE=plan-du-cours.md
DOCX_FILE=plan-du-cours.docx

pandoc                    \
  --from markdown_github  \
  --to docx               \
  --output $DOCX_FILE     \
  $MD_FILE

open $DOCX_FILE

