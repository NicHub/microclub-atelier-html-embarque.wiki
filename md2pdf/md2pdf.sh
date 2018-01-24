 #!/bin/bash

# ##########
#
# md2pdf.sh ⇒ transforme les fichiers Markdown en fichiers PDF
#
# ##########

shopt -s expand_aliases
alias pandoc2="/usr/local/bin/pandoc"
pandoc2 --version

function MD2HTML
{
    echo "Génération de '$HTML_FILE'"
    TEMPLATE=pandoc-html-template.html
    pandoc2                                              \
        --standalone                                     \
        --from gfm+hard_line_breaks                      \
        --to html                                        \
        --highlight-style pygments                       \
        --section-divs                                   \
        --email-obfuscation references                   \
        --mathjax                                        \
        --data-dir=$CUR_DIR                              \
        --css=$CSS_FILE                                  \
        --self-contained                                 \
        --template=nico.html                             \
        --metadata="title":"Cours HTML embarqué"         \
        --metadata="author":"Nicolas Jeanmonod"          \
        --output $HTML_FILE                              \
        $MD_FILE
}

function HTML2PDF
{
    echo "Génération de '$PDF_FILE'"
    prince $HTML_FILE -o $PDF_FILE --javascript --verbose
    open $PDF_FILE
}

function replaceText
{
    sed -i "s/DateModifParScript/DRAFT $NOW1/g" $HTML_FILE
    sed -i "s/DateMetaModifParScript/$NOW2/g" $HTML_FILE
    sed -i "s/.sourceCode { overflow: visible; }/.sourceCode { overflow: hidden; }/g" $HTML_FILE
}

function DO_ALL
{
    pwd
    MD2HTML
    replaceText
    HTML2PDF
}

SCRIPT=`realpath $0`
CUR_DIR=`dirname $SCRIPT`
NOW1=`date "+%Y-%m-%d %H:%M:%S"`
NOW2=`date "+%Y-%m-%dT%H:%M:%S"`
CODE=microclub-atelier-html-embarque
TITRE="Cours HTML embarqué"
AUTHOR="Nicolas Jeanmonod"
CSS_FILE=style.css
MD_FILE="../01-cours-1-intro.md ../02-cours-1-html.md ../03-cours-1-css.md ../04-cours-1-js.md"
HTML_FILE=$CODE.html
PDF_FILE=$CODE.pdf
DO_ALL
