---
abstract: |
    API developers need to frequently push good quality documents to their
    users. Just throwing an API specification onto a website is not good
    enough and will make life very hard for other developers.

    This article focuses on how to create and publish documentation quickly
    and easily using a development workflow. Using Free tools and free of
    cost hosting services, plus some time to set up a docs "build, review
    and publish" system, you can make edits quickly and easily so that the
    documentation is more likely to be kept up to date and be useful.

    This article was originally presented at Linux Conf AU 2018 in the
    Developer's Miniconf session
author:
- 'Alec Clews, <alec.clews@papercut.com>'
institute: 'PaperCut Software Pty Ltd, Melbourne Australia'
tags: 'documentation, tools, pandoc, API documentation'
title: 'LCA 2018: Publish API docs with "old skool" Free tools'
---

API developers need to provide their community with good quality API
documents and it needs to be current, correct and useful Just throwing
an API specification onto a website, maybe with a coouple of simple
examples from your unit tests, will confuse your community and make
their life harder. Result? Fewer people using your API and more work to
support people who are using your API incorrectly.

This article will focus on how to create and publish documentation
quickly and easily as part of good developer workflow. Using free tools
and hosting services, plus some time to set up a docs "build" system you
can make edits quickly and easily, so that the documentation is more
likely to be kept up to date and be useful.

This article provides some guiding principles and some detailed examples
of how you might implement such a system with a specific tool chain.
However you'll need to adapt these ideas for your specific needs and
environment.

First lets look at some fundamental questions. The WHY and WHO

Why
===

When you create an API you need people to use it. The more it gets used
the greater it's value. There are a few different critical success
factors for a successful API, they include

1.  Is it useful?
2.  Does it work correctly?
3.  Is it easy to use?
4.  Do customers know about it?
5.  What is the competitive landscape and supporting ecosystem?

A major factor is the "Is it easy to use?" criteria is good quality
documentation that makes using your API as "frictionless as possible.
That is what the rest of this article is about.

Investing in good quality documentation makes sense because:

1.  It makes adoption of your API easier and so more likely
2.  Support costs are reduced
3.  Your solution looks good

Who
===

When creating content of **any** type it's of vital importance to
consider who your audience is. For instance the audience for this
material is experienced developers who may not have written

For public API the following comments are generally applicable

1.  Your audience may use the same language as you and may have trouble
    in any reading complex text your provide
2.  Readers will have varying levels of skill and experience, assuming
    knowledge may make it very hard to adopt your API
3.  Don't assume a specific set of developer tools and implementation
    languages. Most network APIs are language agnostic
4.  Cultural differences can also play in role. For instance developers
    from larger organisations may struggle to adopt casual and
    frequently updated information, or consume information from videos
    and other multimedia formats.

Now we have a landscape we can start to look at what we need to create

What
====

Good quality documentation needs to include a variety of material to
make complex details easier to understand. For instance

-   Pictures and diagrams
-   Complete example solutions
-   Sample code
-   Textual explanations
-   Generated API documentation (for instance output from the `javadoc`
    utility)

I have listed these items in a specific order that I feel they need to
be emphasized.

-   A picture is worth a thousand words
-   Complete solutions provide context and show, in a concrete manner,
    how the various features together work together
-   Small code samples can emphasise specific technicalities
-   Textual explanations can fill in the details and provide additional
    information
-   API documentation provides the back up reference material

How
===

Use tools!

Use a range of tools to help create and manage documentation. The tool
selection will often vary depending on the project, for instance to
create the material for this article I used Graphiz for the first time.

The basic idea is that all my inputs are text files where possible. So
for instance I use tools like [Plantuml](http://plantuml.com/) and
[Graphiz](https://graphviz.gitlab.io/) to create pictures from text. If
that's not an option then I use tools like [Dia Diagram
Editor](http://dia-installer.de/) or [Freeplane](http://freeplane.org)
that can create images files from input files controledd from the
command line (so that Make can control it).

For the actual text processing I have a core collection of tools used on
most projects.

-   Pandoc - a sophisticated tool to create final documents from source
    documentation. In our example we are going to create Pandoc Markdown
    as our source format and output html, pdf, and GitHub Markdown. The
    advantage of Pandoc is that is can create a wide varorty of output
    formats, including PDF, HTML, GitHub Markdown, text and popular word
    processor formats.
-   M4 macro processor - a macro processor is a tool that copies it's
    input to it's output, but changes the output depending on the
    directives it finds in the input along the way. This is very useful
    for copying in source code fragments or the output from running
    commands.
-   Make - Automates the documentation build

You also need your favourite text editor and version control tool. I'm
using Git because I cam publishing material to GitHub.

As I publish a lot of material via GitHub I use
[Gollum](https://github.com/gollum/gollum) as part of my documentation
review workflow. More about using GitHub as a publication platform here.
\#TODO

Tool Setup
----------

Most of the above tools can be install via your package manager, for
instance:

    # Add core doc tools
    sudo apt-get install -y pandoc plantuml make m4 vim-gtk git

    # Want to build PDF with Pandoc
    apt-get install texlive

Now I install Gollum to preview Wiki content before pushing to GitHub.
Noet that you will need a working Ruby environment for this

    # Install Gollum for for Preview
    sudo apt-get -y install libicu-dev
    gem install gollum rdiscount github-markdown charlock_holmes

A complete example setup
script[`toolSetup.sh`](https://github.com/alecthegeek/lca2018/) is
provided

Using the tools
---------------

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

### Setting up a Makefile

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
    `[[m4_changequote([[, ]])]]`. It makes quoting arguments easier,
    especially when dealing with commands passed to the shell.

You can look in the source file for this content so see how this is done
