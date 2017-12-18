Setup
=====

I use a range of tools to help create and manage documentation

-   Pandoc - a sophisticated tool to create final documents from source
    documentation. In our case we are going to use Pandoc Markdown as
    our source format and output html, pdf, GitHub Markdown and word
    counts.
-   M4 macro processor - a macro processor is a tool that copies it's
    input to it's output, but changes the output depending on the
    directives it finds in the input along the way. This is very useful
    for copying in source code framgements or the output from running
    commnands.
-   Plantuml - turns short scripts into simple UML diagrams. There are
    useful for showing the sequence of API calls or how various
    components in the solution are connected
-   Make - Automates the documentation build

You also need your favourite text editor and version control tool.

As I publish a lot of material via GitHub I use Gollum as part of my
documention review workflow. More about using GitHub as a publication
platform here. \#TODO

    # Install Gollum for for Preview
    sudo apt-get -y install libicu-dev
    gem install gollum rdiscount github-markdown charlock_holmes

Full details are provide in the
[`toolSetup.sh`](https://github.com/alecthegeek/lca2018/) script.

Using the tools
===============

The there are a variety of inputs: \* Text \* Program code \* Program
output \* Diagrams \* Generated API docs etc)

and one or more output options \* Multiple html or markdown pages \* One
large html file \* PDF document or other format for publication

Here are some examples of how you can use the tools to generate your
final documents.

Firtly let's just create a simple PDF file

images/toolsInUse2PDF.png

Now let's actually create a set up markdown ready for publiction to
GitHub.

images/toolsInUse2GitHub.png

It would also be useful to get a word count
