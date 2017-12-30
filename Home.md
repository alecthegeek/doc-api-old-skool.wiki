
<h1>
Publish API docs with “old skool” Free tools
</h1>

Author: Alec Clews (PaperCut Software)

Abstract:
```
API developers need to frequently push good quality documents to their
users. Just throwing an API specification onto a website is not good
enough and will make life very hard for other developers.

This article focuses on how to create and publish documentation quickly
and easily using a development workflow. Using Free tools and free of
cost hosting services, plus some time to set up a docs “build, review
and publish” system, you can make edits quickly and easily so that the
documentation is more likely to be kept up to date and be useful.

This article was originally presented at Linux Conf AU 2018 during the
Developer’s Miniconf session
```

# Front Matter

## Acknowledgment

This article is based on work done at [PaperCut
Software](https://www.papercut.com/) who kindly sponsored this
publication. The techniques discussed in this article are used daily to
publish material to PaperCut development partners.

## Copyright and License

The content of this document, and all related material, are Copyright
(C) 2017-18 Alec Clews. All rights reserved under the terms of the
following license.

This material is licensed under a [Creative Commons
Attribution-ShareAlike 4.0
International](https://creativecommons.org/licenses/by-sa/4.0/) license.

You are free to:

  - Share — copy and redistribute the material in any medium or format

  - Adapt — remix, transform, and build upon the material for any
    purpose, even commercially.

The licensor cannot revoke these freedoms as long as you follow the
license terms.

Under the following terms:

  - Attribution — You must give appropriate credit, provide a link to
    the license, and indicate if changes were made. You may do so in any
    reasonable manner, but not in any way that suggests the licensor
    endorses you or your use.

  - ShareAlike — If you remix, transform, or build upon the material,
    you must distribute your contributions under the same license as the
    original.

  - No additional restrictions — You may not apply legal terms or
    technological measures that legally restrict others from doing
    anything the license permits.

Please see the LICENSE file on in the source repository \#TODO Add link

# Introduction

![A Clever Meme](images/meme.jpg
"One Does Not Simply Generate API Docs")  

API developers need to provide their community with good quality API
documents that are current, correct and useful. Just throwing an API
specification onto a website, maybe with a couple of simple examples
from your unit tests, will confuse your community and make their life
harder. Result? Fewer people using your API, and more work to support
people using your API incorrectly.

This article will focus on how to create and publish documentation
quickly and easily as part of good developer workflow. Using free tools
and hosting services, plus some time to set up a docs “build” system you
can make edits quickly and easily so that the documentation is more
likely to be kept up to date, and be useful.

We will discuss at some guiding principles and considerations before
providing detailed examples of how you might implement such a system
with a specific toolchain. However, you’ll need to adapt these ideas to
your specific needs and environment. Each project will be different, for
instance I added Graphviz to my normal tool chain for this project so
that I could create data flow diagrams.

First, let’s look at some fundamental questions. The WHY and WHO

# Why is API documentation important?

When you create an API you need people to use it. The more it gets used
the greater it’s value. There are a few different critical success
factors for a good API, they include

1.  Is it useful?
2.  Does it work correctly?
3.  Is it easy to use?
4.  Do customers know about it?
5.  What is the competitive landscape and supporting ecosystem?

So an important factor is how “Is it easy to use” is our API. This is
often a subjective, but good quality documentation helps make using your
API as “frictionless as possible. That is what the rest of this article
is about.

Investing in good quality documentation makes sense because:

1.  It makes adoption of your API easier and so more likely
2.  Support effort is reduced
3.  It will give potential users greater confidence in the underlying
    quality of your solution

# Who are we writing our documentation for?

When creating content of **any** type it’s of vital importance to
consider who your audience is. For instance, the audience for this
material is experienced developers who may not have written
documentation for general consumption before.

For a public API the following comments are generally applicable

1.  Your audience may not be confident with language you use to write
    your documentions, and may have trouble reading any complex text you
    provide
2.  Readers will have varying levels of skill and experience, and
    assuming specific knowledge may make it very hard to adopt your API
3.  Don’t assume a specific set of developer tools and implementation
    languages. Most network APIs are language agnostic and even if your
    API requires a specific language the other tooling may be different
    (e.g. build tools)
4.  Cultural differences can also play a role. For instance, developers
    from larger organisations may struggle to adopt casual and
    frequently updated information or consume information from videos
    and other multimedia formats.

Now we have a landscape we can start to look at what we need to create
to support the successful adoption of our API as widely as possible.

# What do we need to create?

API documentation must be:

  - Useful
  - Easy to understand
  - Accurate
  - Complete
  - Current

## Keep the Documentation Current

Obviously this takes effort, and that effort must be ongoing.

> \`\`*Writing your docs once and then never touching them again is
> basically the same thing as planting a garden in the start of the
> season and then just leaving it alone and hoping it grows beautiful
> with nothing invasive, no weeds, nothing bad. Sure you might have a
> few things that are still there at the end of the season, just like
> some parts of your docs will still be accurate even if you don’t
> update them.*

> *But abandoned documentation, just like an abandoned garden, will get
> more and more inaccurate and even dangerous to its users as time goes
> on. Treat reports of difficulty with your docs or inaccuracy in them
> as seriously as you treat reports of dead plants or dangerous
> infrastructure in a garden that you want to keep welcoming and
> beautiful.*’’

> **E. Dunham, speaking at [GitHub
> Universe](https://youtu.be/eHWPkOVoJW8?t=29m21s), October 2017** \`
> Ease of update and publication are fundamental to help ease to burden
> of continues maintenance.

## Make the Documentation easy to understand

Good quality documentation needs to include a variety of material to
make complex details easier to understand. For instance

1.  Pictures and diagrams
2.  Complete example solutions and reference implementations
3.  Build instructions and scripts
4.  Sample code
5.  Textual explanations
6.  Generated API documentation (for instance output from the `Javadoc`
    utility)

I have listed these items in a specific order that I feel they need to
be emphasized.

1.  A picture is worth a thousand words\`
2.  Complete solutions provide context and show, in a concrete manner,
    how various features work together
3.  Small code samples can emphasise specific details
4.  Textual explanations can fill in the details and provide additional
    information
5.  API documentation provides the backup reference material

## Keeping the material Complete, Current and Accurate

This is where the hard work comes in and there is no way to automate
this:

1.  Make sure that all API changes are reflected in the documentation as
    soon as possible
2.  Keep sample code up to date and use to test your assumptions about
    the API
3.  Respond to community questions by updating the documentation rather
    than answering directlry
4.  Fix all reported documentation bugs as soon as possible. Encourage
    your community to report issues\`

# How can we create, maintain and manage this content?

## Content Format and Text Manipulation

The simplest solution I have found it to use Markdown as my text input
format, either

  - [GitHub
    Markdown](https://guides.github.com/features/mastering-markdown/)
    (gfm) OR
  - [Pandoc Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown)
    (pmd)

Text written in gfm can be pubished directectly to a GitHub wiki and if
is you publishing engine then it’s the simplest route. However Pandoc
provides the ability to pubish material in multeiple formats, including
html, pdf and many others. This makes it a more flexible choice.

The core of this document tool chain is the m4 macro processor. This
engine does most of the heavy lifing and allows the documentation to be
manupulated in different ways:

  - Insert the contents of other files
  - Define macros to automate a common action (e.g. some specific
    Markdown formatting) that can be applied repeatedly. This reduses
    maintainence when somthing needs to be changed
  - Run some arbitrary shell command and insert the content. This is
    useful in a few dirrent ways:
      - Run a sample program and insert the output into the document
      - Use the power of the Bash script engine and the rich set of UNIX
        test processing tools to create content. For instance
          - Extract small pieces of code to inserted
          - Run utilities to create additional program documention for
            inclusion

Use a range of tools to help create and manage documentation. The tool
selection will often vary depending on the project:

  - What format is the current documentation in?
  - How will the information be updated and published?
  - What sort of content and artifacts are required?

For the documents I manage I have five core principles I apply as widely
as possible:

1.  All material is edited and controlled in text files
2.  Everything is generated and published via a build tool. Have as few
    manual process as possible
3.  Changes can be made and published as soon as possible (usually
    within minutes of identifying the need)
4.  Don’t repeat things – in particular use existing program code and
    the results of running those programs
5.  Know when to be to break the “rules”

My tool chain has a few “goto” tools that I use all the time

  - Pandoc - a sophisticated tool to create output documents from
    markdown text In our example, we are going to use Pandoc Markdown as
    our source format and output HTML, pdf, and GitHub Markdown as
    needed. The other advantage with Pandoc is that if we currently have
    internal API documentation written in tools like MS Word we can
    export it to Markdown format when starting our documentation
    project.

  - Plantuml – allows me to create simple UML diagrams from small text
    files.

  - M4 macro processor - a macro processor is a tool that copies it’s
    input to its output, but changes the output depending on the
    directives it finds in the input along the way. This is very useful
    for copying in source code or the output from running commands.

  - Make - Automates the documentation build and makes it easier to run
    various tool chain.

You also need your favourite text editor and version control tool. I’m
using Git because I will publish material to GitHub.

As I publish a lot of material via GitHub I also use
[Gollum](https://github.com/gollum/gollum) as part of my documentation
review workflow. More about using GitHub as a publication platform here.
\#TODO

Other tools you can consider include:

  - Graphviz, mentioned earlier
  - GNU Dia diagramming tool

## Tool Setup

Most of the above tools can be install via your package manager, for
instance:

``` 
# Add core doc tools
sudo apt-get install -y plantuml graphviz make m4 vim-gtk git python3-pip python3-dev python3-setuptools python3-wheel
# Can't install Pandoc from standard repos because it's very out of date
cd /tmp
wget https://github.com/jgm/pandoc/releases/download/2.0.5/pandoc-2.0.5-1-amd64.deb
sudo dpkg --install pandoc*.deb

# Want to build PDF files with Pandoc, need latex
apt-get install texlive

# Want x ref for figures in Pandoc
pip install --upgrade --pre pandoc-figno


```

Now I install Gollum to preview Wiki content before pushing to GitHub.
Note that you will need a working Ruby environment for this

``` 
# Install Gollum for for Preview
sudo apt-get -y install libicu-dev
gem install gollum rdiscount github-markdown charlock_holmes


# Install gh-md-toc  from https://github.com/ekalinin/github-markdown-toc

mkdir ~/bin
wget https://raw.githubusercontent.com/ekalinin/github-markdown-toc/master/gh-md-toc -o ~/bin/gh-md-toc
chmod a+x ~/bin/gh-md-toc

if  ! -x ~/bin/gh-md-toc  ; then
  # Only works on GNU systems? Beware Mac users
  printf '\n# Added for install of gh-md-toc %(%F)T\nPATH=~/bin:$PATH\n' >> ~/.bashrc
  echo "PATH updated. Please restart terminal session"
fi

```

A complete example setup
script[`toolSetup.sh`](https://github.com/alecthegeek/lca2018/) is
provided

## Using the tools

Then there are a variety of inputs:

  - Text
  - Program code
  - Program output
  - Diagrams
  - Generated API docs etc

and one or more output options

  - Multiple HTML or markdown pages
  - One large HTML file
  - PDF document or other format for publication

Here are some examples of how you can use the tools to generate your
final documents.

Figure [1](#fig:makePDF) shows the steps to create a simple PDF file

![Figure 1: Creating a PDF file](images/toolsInUse2PDF.png)

The steps, see figure [2](#fig:makeMD), to create a set of markdown
files is very similiar.

![Figure 2: Creating GitHub wiki files](images/toolsInUse2GitHub.png)

It would also be useful to get a word count by creating plain text
output and then running that through `wc -w`.

From the above diagrams, it’s pretty obvious that this whole process is
complex and needs to be automated. You can use whatever build tool you
want, I use [GNU Make](https://www.gnu.org/software/make/).

## Setting up a Makefile

So from figure [1](#fig:makePDF) we can see some of the steps we need to
automate the process

Creating a file of Pandoc markdown from M4 macro text

``` 
# Create a Pandoc markdown file by running m4
%.pmd: %.m4 $(THISMAKEFILE)
    m4 -P $< > $@

```

Now creating a PDF from a pandoc file

``` 
# Create a PDF from Pandoc Markdown file
$(PROJECT).pdf: $(PROJECT).pmd $(IMAGES) $(THISMAKEFILE) 
    pandoc $(PANDOC_PDF_FLAGS) $< -o $@

```

The commands to create a file of markdown, instead of a PDF file, are
slightly different.

    # Create a GitHub markdown file by running Pandoc. Then create TOC.
    Home.md: $(PROJECT).pmd  $(IMAGES) template.markdown $(THISMAKEFILE)
        pandoc $(PANDOC_MD_FLAGS) -o $@ $<

Note:

    PANDOC_MD_FLAGS := --number-sections --standalone -f 
    markdown+startnum+smart+yaml_metadata_block --filter pandoc-fignos 
    -t gfm --template=template.markdown
    PANDOC_PDF_FLAGS := --number-sections --standalone -f 
    markdown+startnum+smart+yaml_metadata_block --filter pandoc-fignos 
    -V documentclass=article --toc

However there are two important pieces missing:

  - Running an exectble program to include it’s output in the
    documentation
  - Extracting specific lines from files to include their contents in
    the documentation using a stream editor.

This function is provided by the m4 macro processor.

M4 reads it’s input file, and as it encourters m4 specific commands it
modifies the input before copying everting to the output.

For example to copy the installation steps for the Gollum wiki server
into this document I add the folowing
    text:

    m4_esyscmd([[sed -ne '/Install Gollum/,$p' ../filerepo/toolSetup.sh]])

which results in

``` 
# Install Gollum for for Preview
sudo apt-get -y install libicu-dev
gem install gollum rdiscount github-markdown charlock_holmes


# Install gh-md-toc  from https://github.com/ekalinin/github-markdown-toc

mkdir ~/bin
wget https://raw.githubusercontent.com/ekalinin/github-markdown-toc/master/gh-md-toc -o ~/bin/gh-md-toc
chmod a+x ~/bin/gh-md-toc

if  ! -x ~/bin/gh-md-toc  ; then
  # Only works on GNU systems? Beware Mac users
  printf '\n# Added for install of gh-md-toc %(%F)T\nPATH=~/bin:$PATH\n' >> ~/.bashrc
  echo "PATH updated. Please restart terminal session"
fi

```

Couple of tips for using `m4`

1.  Use the `-P` option so that all macro names and other directives
    start with `m4_` to make them stand out
2.  At the start of your text put the command  
    `m4_changequote([[, ]])`  
    It makes quoting arguments easier, especially when dealing with
    commands passed to the shell.

You can look in the source file for this content to see how this is done

## The Gory Details\! Using M4 and Sed

Making all these tools work together smoothly can be a lot of work.

1.  Tools break when packages get upgraded – take a lot of notes so that
    you can re-apply your packages
2.  All the various flags and options for each tool ensure that the
    Makefile is complex.

However, the payoff is that once it’s all working you can edit, review
and push changes in less than five minutes. Not only does this save a
huge amount of time, but it means that I will make a change as soon as I
need to because it’s so easy.

So let’s look at some specific examples. I have a simple Python script
that exposes a simple API. You can find the source code [here](#TODO).

The code is layed out out in a specific way because I plan to:

  - extract specific portions of code to include in my documentation
  - use Python’s built-in documentation features to create content

To start with let’s extract some API documentation:

  - `authApp()` – Validate application credetionls and return a sessions
    ID
  - `userExists()` – Does a user exist?
  - `getActiveUserUUID()` – Get the UUID for given active user
  - `getUserUUIDbyStatus()` – Get the UUID for a given user, any status
  - `getUserAllDetails()` – Get all the user details for a given active
    user
  - `getAllUsersByStatus()` – List all the users, filtered by their
    active status

This information is extracted directly from the code. If the code
changes then all we need to do is regenerate the docs. **Note**: This is
usually not sufficient. Any changes to the semantics of the API need to
be documented by updating (or adding) related material.

The `m4` directive to generate the above documentation is complex, but
worth discussing in detail because it shows the flexibly of using the
UNIX text processing tools

``` bash numberLines
m4_syscmd([[for i in \
$(sed -nEe '/server.register_function/s/^.+server.register_function\(([^)]+)\)/\1/p' \
  ../filerepo/src//server.py)
do
  /bin/echo -n '* `'$i'()` -- '
  /bin/echo $(python3 -c "import sys
sys.path.insert(0,\"../filerepo/src\")
import server
print(server.$i.__doc__)")
done]])
```

Line 2 extracts a list of the method calls exported by the API. This
depends on the Python XML-RPC library feature that uses the
`register.function()` to export an API call. The use of `sed` here is
fairly advanced and a detailed explanation of this pattern substitution
could almost make another talk\! However it’s fair to say that you can
use any sophisticated pattern matching and substitution tool you want,
for instance Gawk, Perl or Python.

Line 7-10 is a short Python script that extracts the `__doc__` attribute
on each API method. Again this is another language specific feature and
requires that developers keep the doc strings current and accurate. But
that do that anyway, right?

Line 5 just prints out the method name nicely formatted so that the
docstring can be added

The rest is Bash control loop to iterate through each API call and glue
the various utilities together.

Now let’s use similar techniques to show how to use the API. I have a
working client example at \#TODO

and I need to highlight various aspects of API use.

First let’s show how to set up a client for connection

``` python
import xmlrpc.client

host = "localhost"
port = "8080"
urlEndPoint="http://"+host+":"+port+"/users"

proxy = xmlrpc.client.ServerProxy(urlEndPoint) 
```

the m4 directive to do this
    is

    m4_esyscmd([[sed -ne '/import xmlrpc.client/,/proxy/p' ../filerepo/src/client1.py]])

This time I am using specific code lines (from the `import` to the
creation of a `proxy` object) to identify the lines for extraction.

Again any fixes to the example code will be automatically included the
next time the documentation is regenerated.

Now let’s see how to use an API method, which gives an opportunity to
see how to use `sed` in to extract and reformat content in other ways.

The first step in using the API is to authenticate the application
seesion with the server

``` bash
m4_esyscmd([[sed -ne '/proxy.authApp/p' ../filerepo/src/client1.py]])
```

``` python
    sessionID = proxy.authApp("app1","secret1")
```

Notice that the above code fragement has been indented because it’s
intended in the code. Let’s get ride of
that

``` bash
m4_esyscmd([[sed -ne '/proxy.authApp/s/^[[:blank:]]*//p' ../filerepo/src/client1.py]])
```

``` python
sessionID = proxy.authApp("app1","secret1")
```

However, as I said previously, just presenting the developer with a
simple example that does not shows how to handle errors is frustring. So
let’s show some examples of how to handle errors.

Our API call return three classes of error

  - `xmlrpc.client.Fault`
  - `xmlrpc.client.ProtocolError`
  - `ConnectionError`

How do we deal with them?

``` python
except xmlrpc.client.Fault as error:
    print("""\nCall to user API failed with xml-rpc fault!
reason {}""".format(
        error.faultString))
```

which is inserted using the following m4
directive

``` bash
m4_esyscmd([[sed -ne '/xmlrpc.client.Fault/{p;n;p;n;p;n;p;n;q}' ../filerepo/src/client1.py]])
```

This is not super elegant, but solves the problem of just extracting the
1st block for this exception.

# Alternative Approaches

As mentioned previously the specifc tools and techniques used in these
examples are not the only options.

  - Build Tool: Use the automation tool you are most comfortable and
    procutive with.
  - Language specific documentation frameworks. Many modern languages
    now come with tools for the creation of developer documentation. For
    example [Python](https://wiki.python.org/moin/DocumentationTools)
    and [Go](https://blog.golang.org/godoc-documenting-go-code). However
    many of these frameworks are limited because
      - They only work effectively for a single language
      - They encourage the creation of documentation limited to a
        methods and packages/modules without providing the important
        broader context
      - They may be limited to the creation of text only material
      - Only a restricted set of output formats may be provided,
        e.g. HTML only.
    However if you are happy with these constraints setup time can be
    significantly reduced.

# Publishing to GitHub

There is nothing inherently special about publishing content to GitHub.
You should be able to use other services such as GitLab and BitBucket,
but obviously, they will have their own quirks.

I chose GitHub because it was well known, I was familiar with it and at
the time GitLab did not have all the features I needed.

On GitHub you can publish information in the project Wiki or use a
project website with [GitHub Pages](https://pages.github.com/). For a
Free Software project then using GitHub pages makes sense, especially if
your generated API documentation is in HTML format.
