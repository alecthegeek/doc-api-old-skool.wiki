Setup
=====

I use a range of tools to help create and manage documentation

The basic idea is that all my inputs are text files where possible. So
for instance I use tools like [Plantuml](http://plantuml.com/) and
[Graphiz](https://graphviz.gitlab.io/) to create pictures from text. If
that's not an option then I use tools like [Dia Diagram
Editor](http://dia-installer.de/) or [Freeplane](http://freeplane.org)
that can create images files from input files controledd from the
command line (so that Make can control it).

For the actual text processing a collection of tools is required

-   Pandoc - a sophisticated tool to create final documents from source
    documentation. In our case we are going to use Pandoc Markdown as
    our source format and output html, pdf, GitHub Markdown and word
    counts. The advantage of Pandoc is that is can create a wide varorty
    of output formats, including PDF, HTML, GitHub Markdown, text and
    popular word processor formats.
-   M4 macro processor - a macro processor is a tool that copies it's
    input to it's output, but changes the output depending on the
    directives it finds in the input along the way. This is very useful
    for copying in source code fragments or the output from running
    commands.
-   Make - Automates the documentation build

You also need your favourite text editor and version control tool. I'm
using Vim and Git

As I publish a lot of material via GitHub I use Gollum as part of my
documention review workflow. More about using GitHub as a publication
platform here. \#TODO

    # Install Gollum for for Preview
    sudo apt-get -y install libicu-dev
    gem install gollum rdiscount github-markdown charlock_holmes

A complete example setup
script[`toolSetup.sh`](https://github.com/alecthegeek/lca2018/) is
provided

Using the tools
===============

The there are a variety of inputs: \* Text \* Program code \* Program
output \* Diagrams \* Generated API docs etc)

and one or more output options \* Multiple html or markdown pages \* One
large html file \* PDF document or other format for publication

Here are some examples of how you can use the tools to generate your
final documents.

Firstly let's just create a simple PDF file

![Creating a PDF file](images/toolsInUse2PDF.png)

Now let's actually create a set up markdown ready for publiction to
GitHub.

![Creating a GitHub wiki file](images/toolsInUse2GitHub.png)

It would also be useful to get a word count by creating plain text
output and then running that through `wc -w`.

From the above diagrams it's pretty obvious that this whole process
needs to be automated. You can use whatever build tool you want, I
picked [GNU Make](https://www.gnu.org/software/make/).

Setting up a Makefile
---------------------

So from the above pictures we can see the need for some canned Make
recipes.

Creating a file of Pandoc markdown from M4 macro text and creating a PDF
file

    # Create a Pandoc markdown file by running m4
    %.pmd: %.m4 $(THISMAKEFILE)
        m4 -P $< > $@

Now if you notice the from diagrams above we are missing the Stream
Editor process that includes the code fragments. This is because the
Stream Editor (`sed`) is actually run by `m4` by including the following

    m4_esyscmd([[sed -ne '/Install Gollum/,$p' ../filerepo/toolSetup.sh]])

Couple of tips for using `m4`

1.  Use the `-P` option so that all macro names and other directives
    start with `m4_` to make them stand out
2.  At the start of your text input put the command
    `m4_changequote([[, ]])`. It makes quoting arguments easier,
    especially when dealing with commands passed to the shell.

You can look in the source file for this content so see how this is done
