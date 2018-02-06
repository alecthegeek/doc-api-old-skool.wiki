
<h1>
Publish API docs with “old skool” Free tools
</h1>

Author: Alec Clews (PaperCut Software)

Abstract:
```
API developers need to publish good quality documents to their users.
Throwing an API specification onto a website is not good enough and will
make life very hard for your ecosystem

This article focuses on how to create and publish documentation quickly
and easily using a development workflow. Using Free tools and free of
cost hosting services, plus some time to set up a docs “build, review
and publish” system, you can make edits quickly and easily so that the
documentation is more likely to be kept up to date and be useful.

This article was originally presented at Linux Conf AU 2018
```

# Introduction

![A Clever
Meme](https://github.com/alecthegeek/doc-api-old-skool/wiki/images/meme.jpg
"One Does Not Simply Generate API Docs")

API developers need to provide their community with good quality API
documents that are current, correct and useful. Throwing an API
specification onto a website, perhaps with a couple of simple examples
from your unit tests, will confuse your community and make their life
harder. Result?

  - Fewer people using your API, and
  - More work to support people using your API incorrectly.

This article will focus on how to create and publish documentation as
part of good developer workflow. Using free tools and hosting services,
plus some time to set up a docs “build” system, you can make changes
rapidly so that the documentation is more likely to be kept up to date
and be useful.

We will discuss some guiding principles and considerations before
providing detailed examples of how you might implement such a system
with a specific toolchain. However, you’ll need to adapt these ideas to
your specific needs and environment. Each project will be different.

First, let’s look at some fundamental questions. The WHY and WHO

## Acknowledgments

This article is based on work done at [PaperCut
Software](https://www.papercut.com/) who kindly sponsored this
presentation at [Linux Conf AU 2018](https://linux.conf.au/2018). The
techniques discussed in this article are used daily to publish material
to various PaperCut development partners, as well as the creation of
blog posts and magazine articles.

The content in this article was updated and improved after the author
attended Linux Conf AU 2018. Specific sources of inspiration were:

  - [Writing Workshop for Devs](https://youtu.be/FJHsnqyvOjY) presented
    by [Heidi Waterhouse](https://www.heidiwaterhouse.com/)

  - [Practical hands-on accessibility](https://youtu.be/_B1o6DyLCVY)
    presented [Nicolas Steenhout](https://twitter.com/vavroom)

# Why is API documentation important?

When you create an API you need people to use it. The more it gets used
the greater it’s value. There are a few different critical success
factors for a good API, they include

1.  Is it useful?
2.  Does it work correctly?
3.  Is it easy to use?
4.  Does the community know about it?
5.  What is the competitive landscape and supporting ecosystem?

Good documentation supports the success of your API by making it easier
to implement API based solutions. It should make using your API as
“frictionless as possible and the suggestions below support that
objective.

Investing in good quality documentation makes sense because:

1.  It makes adoption of your API easier and more likely
2.  Support effort is reduced
3.  It will give potential users greater confidence in the underlying
    quality of your software

# Who are we writing our documentation for?

When creating content of **any** type it’s vital to consider who your
audience are. For instance, the audience for this material is
experienced developers and community managers who:

  - Need to reduce the amount offer it takes to maintain their
    documentation.
  - May not have created documentation for general consumption before

(Some technical understanding of the UNIX command line environment is
assumed)

For an externally published API the following comments are generally
applicable

1.  Your audience may not be confident with human language you use to
    write your documentation, and may have trouble reading any complex
    text you provide
2.  Readers will have varying levels of skill and technical experience,
    and assuming specific knowledge may make it very hard to adapt your
    API
3.  Don’t assume a specific set of developer tools and implementation
    languages. Most network APIs are language agnostic. Even if your API
    requires a specific language the other tooling may be different
    (e.g. build tools)
4.  Organisational cultural differences can also play a role. For
    instance, developers from larger, older, organisations may struggle
    to adapt to casual and frequently updated information or consume
    information from videos and other multimedia formats.

Now we have a landscape we can start to look at what we need to create
and support the successful adoption of our API as widely as possible.

# What do we need to create?

API documentation must be:

  - Useful
  - Easy to understand
  - Accurate
  - Complete
  - Current
  - Accessible

## Make the Documentation Useful and Easy To Understand

![We don’t like walls of
text](https://github.com/alecthegeek/doc-api-old-skool/wiki/images/batmanrobinholywalloftext.jpg)

**Solid walls of text are hard to digest**

Good quality documentation needs to include a variety of material to
make complex details easier to understand. For instance

1.  Pictures and diagrams
2.  Complete example solutions and reference implementations
3.  Build instructions and scripts
4.  Sample code
5.  Textual explanations
6.  Generated API documentation (for instance output from the
    [`Javadoc`](https://docs.oracle.com/javase/8/docs/technotes/tools/windows/javadoc.html)
    utility).

The material listed above is emphasised in a specific order for the
following reasons

1.  A picture is worth a thousand word
2.  Complete solutions provide context and show, in a concrete manner,
    how various features work together. They can also be used as
    templates for developers working on their own solution.
3.  Small code samples can emphasise specific details
4.  Textual explanations can fill in the details and provide additional
    information, *if* they are simple and easy to read
5.  API reference documentation provides the backup material. It is
    important, but on its own it can be unusable for the reasons
    mentioned elsewhere.

Make sure your textual content follows good practice guidelines for
international audiences. For example:

  - Keep sentences simple and short. Avoid compound sentences
  - Be very specific and literal
  - Be consistent and specific in your use of vocabulary. Make sure all
    special terms and acronyms are explained
  - Use white space to make the structure of your documentation obvious.
    For example lists, paragraphs and sections
  - Avoid culturally specific material, such as idioms, jokes etc.

Further suggestions and guidelines [below](#further-reading). You will
need to exercise judgement on what is appropriate for your current and
future audiences.

## Creating Accurate and Complete material

This requires some planning, care and refactoring. Consider carefully
the way that your API will be used. Here are some suggested topics you
should
consider.

# In what situations should developers consider using your API. What are the supported use cases?

\# Are there counter examples that suggest your API may not be an
appropriate choice, and are there any alternatives? \# What is the
typical lifecycle of a solution using your API? \# Does the API require
initialisation? \# Do resources need to be managed as the API is used?
\# Are there any “shutdown” actions required? \# Are there any
variations to the “typical lifecycle” \# What data structures does you
API consume and provide? \# What is the semantic meaning of these
various values? \# What errors can your API return? \# What causes them
\# How should they be handled \# What assumptions does you API make
about the client and the environment in which it’s executing? \# Are
there any best practice recommendations about using the API \# How to
troubleshoot problems carry out debugging.

When you provide complete sample solutions it’s often convenient to
think of them as the *unit tests* for your documentation. If the
documentation does not fully explain the solutions provided then it is
incomplete

## Keep the Documentation Current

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

> **E. Dunham at [GitHub
> Universe](https://youtu.be/eHWPkOVoJW8?t=29m21s), October 2017**

Obviously this requires ongoing effort and commitment.

1.  Keep sample solutions up to date and use these to test your
    assumptions about the API
2.  Respond to community questions by updating the documentation rather
    than answering directly
3.  Fix all reported documentation bugs as soon as possible. Encourage
    your community to report issues.
4.  Keep everything under version control

Make sure that all API changes are reflected in the documentation as
soon as possible. All material will be affected, including: sample
solutions; textual explanations; and diagrams.

**Ease of update and publication are fundamental to help ease to burden
of maintenance and encourages you to keep the content
current.**

## Provide accessible material that can be used by as many people as possible

Providing detailed guidelines on making documentation accessible is
beyond the scope of this document. However some general statements and
recommendations can be made.

  - Follow published good practice guidelines for special needs
    audiences
  - When writing text make sure you consider that your audience are
    diverse:
      - The language you use is not be the same as the language your
        audience uses
      - Some organisations prefer to consume stable assets. Absorbing
        frequent improvements or changes may be a problem and you should
        be transparent about the way you update documentation
  - Be extremely careful with images and diagrams:
      - Make [appropriate use of the `<alt>`
        attribute](https://youtu.be/SBrkSyA-GG4?t=4m15s).
      - Don’t use screenshots. They are often hard to understand, hide
        important information and get out of date very easily.
      - Make sure that any data content provided in images is also
        discussed fully on the text. This allows people using screen
        reading technology to also understand the information.

# How can we create, maintain and manage this content?

## Docs as Code

The underlying approach adopted is to manage documentation in the same
way as we have been managing code for the last few years. This approach
has been called **[docs as
code](http://www.writethedocs.org/guide/docs-as-code/)**.

## Content Format and Text Manipulation

The core objective for this documentation workflow is

> The tools and workflow should allow changes to be published as soon as
> possible (usually within minutes of identifying the need)

There are four core policies to support this:

1.  All material is edited and controlled in text files
2.  Everything is generated and published via a build tool. Have as few
    manual process as possible
3.  Don’t repeat content – in particular reuse existing program code and
    the results of running those programs
4.  Know when to be to ignore the policies in order to be effective

## Creating and managing textual content

The simplest solution I have found is to use Markdown as my base text
format, either

  - [GitHub
    Markdown](https://guides.github.com/features/mastering-markdown/)
    (gfm)
    
    or

  - [Pandoc Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown)
    (pmd), processed by the Pandoc utility

Using Markdown does have limitations, but the simplicity makes it
worthwhile to either ignore or work around them.

Text written in gfm can be published directly to a GitHub wiki, and if
that is your only publishing engine then it’s the simplest route.
However pmd can be formatted, via the Pandoc tool, into in multiple
publication formats, including gfm, HTML, PDF and many others. This
makes pmd a more flexible choice.

If you already use a markup language, such as
[Docbook](http://docbook.org/whatis) or
[reStructuredText](http://docutils.sourceforge.net/rst.html), then
consider continuing to use the text formats you already familiar with.
You can of course still add additional features to your documents by
using the diagramming and macro processing approaches suggested here.

However proprietary word processing formats are generally not useful
because the burden of managing updates is too great. The good news is
that you can use Pandoc to export such formats into an easier to use
markup language of your choice. Using Pandoc to export documentation
from MS Word is explained
[here](https://github.com/alecthegeek/doc-api-old-skool/blob/master/ConvertingWordDocumentsIntoMarkdown.docx)

In the workflow I use there is a lot more text processing going on than
just document formatting. For this I have the easiest approach is to use
a [macro
processor](https://en.wikipedia.org/wiki/General-purpose_macro_processor).

A macro processor is a tool that copies it’s input to its output, but
changes the output depending on the directives it finds in the input
along the way. This is very useful to insert additional content into the
documentation. For instance

  - source code
  - output from running sample solutions.

Text Content can be greatly enhanced by the power of a script engine
(e.g. Bash) and the rich set of UNIX text processing tools, all managed
via the macro processor.

Additionally a macro processor allows the developer to define macros to
automate a common action, e.g. apply some specific Markdown formatting,
that can be applied repeatedly. This reduces maintenance when some
common aspect of the documentation (e.g. code formatting style) needs to
be changed.

## To create and manage diagrams and pictures

Most packages will allow the user to edit pictures in some source
format. It’s then usually required to export the image into a png or
jpeg file for instance. Ideally exporting the image files can be done
from the command line and automated via a build tool.

Even better are diagramming tools that take text files and turn them
into images. Not only are they easier to manage but they can be modified
by a macro processor before the image is created.

## Specific tool suggestions

These are the tools that I have chosen and which work for me in my
current environment. The list does evolve over time and you should make
choices depending on your needs and experience.

  - Macro Processing: [GNU M4](https://www.gnu.org/software/m4/m4.html)

  - Text Formatting: [Pandoc](https://pandoc.org) - a sophisticated tool
    to create output documents from markdown text. In our example,
    Pandoc Markdown is our source format and output created in HTML,
    pdf, and GitHub Markdown as needed. The other advantage with Pandoc
    is that if we currently have internal API documentation written in
    tools like MS Word we can export it to a Markdown format when
    starting our documentation project. This is discussed further
    [here](https://github.com/alecthegeek/doc-api-old-skool/blob/master/ConvertingWordDocumentsIntoMarkdown.docx)

  - Diagramming: [Plantuml](http://plantuml.com/) is a useful
    diagramming tool that can create a number of useful diagrams, for
    example sequence diagrams, class diagrams, etc. An simple example is
    given in the
    [demo](https://github.com/alecthegeek/doc-api-old-skool/blob/87fead6c6c589534bfce2682561fe73815079e29/demo/demo3#L10).
    
    Other drawing tools you may consider include:
    
      - [Graphviz](https://graphviz.gitlab.io/)
      - [GNU Dia](https://wiki.gnome.org/Apps/Dia) diagramming tool,
        which has a command line interface to export image files.
      - [ImageMagick](https://www.imagemagick.org/)

  - Build Automation: [GNU Make](https://www.gnu.org/software/make/) -
    Automates the documentation build and makes it easier to run the
    various parts of the toolchain.

You also need your favourite text editor and version control tool. I’m
using Git because I will publish material to GitHub.

## Tool Setup

Most of the above tools can be installed via your package manager, for
instance on Debian GNU/Linux:

    # Add core doc tools
    sudo apt-get install -y plantuml graphviz make m4 vim-gtk git python3-venv python3-dev python3-wheel python3-setuptools python3-pip python3-pandocfilters python3-psutil python3-wheel
    
    # Actually need to manually install later version of plantuml because Debian version is so out of date
    # This is a dirty hack
    sudo wget https://downloads.sourceforge.net/project/plantuml/1.2018.0/plantuml.1.2018.0.jar -O /usr/share/plantuml/plantuml.jar
    
    # Install a Python virtual env
    
    VENV_HOME=~/py3venv/pandoc
    
    mkdir -p $VENV_HOME
    python3 -m venv $VENV_HOME
    source $VENV_HOME/bin/activate

A complete example setup script,
[`toolSetup.sh`](https://github.com/alecthegeek/doc-api-old-skool/blob/master/toolSetup.sh),
is provided.

## Using the tools

Documentation assets can be of various types

  - Text
  - Program code
  - Program output
  - Diagrams
  - Generated API docs etc

and by using a tool such as Pandoc we can create different publication
formats. For example:

  - Multiple markdown pages
  - Single HTML file
  - PDF document or other format for publication

Here are some examples of how you can use the tools to generate your
final documents.

Figure [1](#fig:makePDF) shows the steps to create a simple PDF file

![Figure 1: Creating a PDF
file](https://github.com/alecthegeek/doc-api-old-skool/wiki/images/toolsInUse2PDF.png)

The steps (see figure [2](#fig:makeMD)) to create a set of markdown
files is very similar, but the images are not embedded in the final
output file.

![Figure 2: Creating GitHub wiki
files](https://github.com/alecthegeek/doc-api-old-skool/wiki/images/toolsInUse2GitHub.png)

From the above diagrams, it’s pretty obvious that this whole process is
complex and needs to be automated. You can use whatever build tool you
want, I use [GNU Make](https://www.gnu.org/software/make/).

## Setting up a Makefile

So from figure [1](#fig:makePDF) we can see some of the steps we need to
automate the generation of various documentation artifacts.

Creating a file of Pandoc markdown from M4 macro text

``` 
# Create a Pandoc markdown file by running m4
article/%.pmd: article/%.m4 $(THISMAKEFILE)
    m4 -P $< > $@

```

Now creating a PDF file from a pandoc file

``` 
# Create a PDF from Pandoc Markdown file
$(PROJECT).pdf: article/$(PROJECT).pmd $(IMAGES) $(THISMAKEFILE) 
    pandoc $(PANDOC_PDF_FLAGS) $< -o $@

```

The commands to create a file of markdown, instead of a PDF file, are
slightly different.

    # Create a GitHub markdown file by running Pandoc
    article/$(PROJECT).md: article/$(PROJECT).pmd  $(IMAGES) _template.markdown $(THISMAKEFILE)
        # Fix the image links
        sed -Ee 's|^(!\^+\]\()|\1$(WIKI_URL)/$(IMAGE_DIR)/|' $< | \
        pandoc $(PANDOC_MD_FLAGS) -o $@

Note that the flags passed to Pandoc are slightly different in each
case:

``` 
PANDOC_MD_FLAGS := --number-sections --standalone -f 
markdown+startnum+smart+yaml_metadata_block --filter pandoc-fignos 
-t gfm --template=_template.markdown

PANDOC_PDF_FLAGS := --number-sections --standalone -f 
markdown+startnum+smart+yaml_metadata_block --filter pandoc-fignos 
-V documentclass=article --toc --resource-path=images

```

We can create images from Plantuml file as follows:

    images/%.png: images/%.plantuml $(THISMAKEFILE)l
        plantuml -tpng $<

However there are two important pieces missing:

  - Running an executable program to include its output in the
    documentation
  - Extracting specific lines from files to include their contents in
    the documentation using a stream editor.

M4 handles this for us as explained below.

It would also be useful to get a word count by creating plain text
output and then running that through `wc -w`.

``` bash
wc: article/$(PROJECT).pmd
    @echo Word count: $$(pandoc $(PANDOC_FLAGS) -t plain  $< | wc -w)
```

# M4 macro processor.

M4 is so central to the workflow used here that it’s worth showing some
additional details. Remember that M4 copies its input to it’s output,
but modifies the content in response to the directives it encounters.

For example to copy the installation steps for the Gollum wiki server
into this document I add the following
    text:

    m4_esyscmd([[sed -ne '/Install Gollum/,+3p' ../filerepo/toolSetup.sh]])

which results in

``` 
# Install Gollum for Preview
sudo apt-get -y install libicu-dev
gem install gollum rdiscount github-markdown charlock_holmes

```

Couple of tips for using `m4`

1.  Use the `-P` option so that all macro names and other directives
    start with `m4_` to make them stand out
2.  At the start of your text put the command  
    `m4_changequote([[, ]])`  
    It makes quoting arguments easier, especially when dealing with
    commands passed to the shell.

You can look in the [source
file](https://raw.githubusercontent.com/wiki/alecthegeek/doc-api-old-skool/article/Article.m4)
for this article to see how this is done

## Using M4 and Sed

Making all these tools work together smoothly requires some learning and
setup.

1.  All the various flags and options for each tool can make the
    Makefile complex.
2.  The build process sometimes break when packages get upgraded – take
    a lot of notes so that you can re-apply your packages and settings

However, the payoff is that once it’s all working you can edit, review
and push changes in less than five minutes. Not only does this save a
huge amount of time, but it means that I will make a change as soon as I
need to because it’s so easy.

So let’s look at some specific examples. I have a simple Python
[script](https://github.com/alecthegeek/doc-api-old-skool/blob/master/src/server.py)
that exposes a simple API.

The code is laid out in a specific way because I plan to:

  - extract specific portions of code to include in my documentation
  - use Python’s built-in documentation features to create content

To start with let’s extract some API documentation:

  - `authApp()` – Validate application credentials and return a session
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
  ../filerepo/src/server.py)
do
  /bin/echo -n '* `'$i'()` -- '
  /bin/echo $(python3 -c "import sys
sys.path.insert(0,\"../filerepo/src\")
import server
print(server.$i.__doc__)")
done]])
```

Line 2-3 extracts a list of the method calls exported by the API. This
depends on the Python XML-RPC library feature that uses the
`register.function()` to export an API call. The use of `sed` here is
fairly advanced and a detailed explanation of this pattern substitution
could almost make another talk\! However. It’s fair to say that you can
use any sophisticated pattern matching and substitution tool you want
for instance, Gawk, Perl or Python.

Line 6-9 is a short Python script that extracts the `__doc__` attribute
on each API method. Again this is another language specific feature and
requires that developers keep the doc strings current and accurate. But
they do that anyway, right?

Line 6 just prints out the method name nicely formatted so that the
docstring can be added

The rest is a Bash control loop to iterate through each API call and
glue the various utilities together.

Now let’s use similar techniques to show how to use the API. I have a
working client
[example](https://github.com/alecthegeek/doc-api-old-skool/blob/master/src/client1.py)
and I need to highlight various aspects of API use.

First let’s show how to set up a client for connection

``` python
import xmlrpc.client

host = "localhost"
port = "8080"
urlEndPoint="http://"+host+":"+port+"/users"

proxy = xmlrpc.client.ServerProxy(urlEndPoint) 
```

The M4 directive to do this
    is

    m4_esyscmd([[sed -ne '/import xmlrpc.client/,/proxy/p' ../filerepo/src/client1.py]])

This time I am using specific code lines (from the `import` to the
creation of a `proxy` object) to identify the lines for extraction.

Again any fixes to the example code will be automatically included the
next time the documentation is regenerated.

Now let’s see how to use an API method, which gives an opportunity to
see how to use `sed` in to extract and reformat content in other ways.

The first step in using the API is to authenticate the application
session with the server

``` bash
m4_esyscmd([[sed -ne '/proxy.authApp/p' ../filerepo/src/client1.py]])
```

inserts the Python code

``` python
    sessionID = proxy.authApp("app1","secret1")
```

Notice that the above code fragment has been indented because it’s
intended in the code. Let’s get rid of that

``` bash
m4_esyscmd([[sed -ne '/proxy.authApp/s/^[[:blank:]]*//p' \
             ../filerepo/src/client1.py]])
```

gives us

``` python
sessionID = proxy.authApp("app1","secret1")
```

However, as I said previously, just presenting the developer with a
simple example that does not shows how to handle errors is frustrating.
So let’s show some examples of how to handle errors.

Our API call return three classes of error

  - `xmlrpc.client.Fault`
  - `xmlrpc.client.ProtocolError`
  - `ConnectionError`

How do we deal with them? Here is an example taken from the solution

``` python
except xmlrpc.client.Fault as error:
    print("""\nCall to user API failed with xml-rpc fault!
reason {}""".format(
        error.faultString))

```

The corresponding M4 directive is

``` bash
m4_esyscmd([[gawk \
    '/xmlrpc.client.Fault/ {p++} p>0 {p++;print} p>5 { exit}' \
                                    ../filerepo/src/client1.py]])
```

I’m using Gawk here, instead of Sed, because

1.  Using Sed in this situation was inelegant
2.  It shows that you can choose whichever text processing tool is best
    for the job.

# Alternative Approaches

As mentioned previously the specific tools and techniques used in these
examples are not the only options.

  - Build Tool: Use the automation tool you are most comfortable and
    productive with.

  - Language specific documentation frameworks: Many modern languages
    now come with tools for the creation of developer documentation. For
    example [Python](https://wiki.python.org/moin/DocumentationTools)
    and [Go](https://blog.golang.org/godoc-documenting-go-code). However
    many of these frameworks may be limited because
    
      - They only work effectively for a single programming language
      - They encourage the creation of documentation limited to a
        methods and packages/modules without providing the important
        broader context
      - They may be limited to the creation of only textual material
        with no support for diagrams
      - Only a restricted set of output formats may be provided,
        e.g. HTML only.
    
    However, if you are happy with these constraints setup time can be
    significantly reduced.

  - Macro Processors: There are a variety of such tools available.
    Choose whichever works for you

  - Diagramming Tools: You will need to be flexible depending on your
    specific project.

# Publishing Platform

## Choice of publication platform

At some point it’s important to make the documentation you created
available to your ecosystem.

Your users will generally expect to be able to access information via
the internet on demand. This has made publication via HTTPS mandatory.

However it’s also possible that other formats may be required. For
instance there have been cases where PDF files have to be supplied for
contractual reasons.

I publish material on GitHub repository wikis. GitHub was chosen because
it was well known, I was familiar with it, and at the time GitLab did
not have all the features I needed.

There is nothing inherently special about publishing content to GitHub.
You should also be able to use other services such as GitLab and
BitBucket, but obviously they will have their own quirks.

You can also run your own website of course with whatever underlying
engine makes sense for you.

On GitHub you can publish documentation in the

  - Repository
    [Wiki](https://help.github.com/articles/about-github-wikis/) or
  - Use [GitHub Pages](https://pages.github.com/) as a more traditional
    set of web pages.

For a Free Software project using GitHub pages makes sense, especially
if your generated API documentation is already in HTML format. Of course
Pandoc can create HTML output for you from markdown, or you can use a
static site generator (for example [Jekyell](https://jekyllrb.com/)) to
create HTML assets.

I post documentation on the repository wiki and write the bulk of my
text in GitHub flavoured Markdown (gfm). This gives me some degree of
control on who can access the information which may be required for
commercial reasons. However this does require the purchase of a GitHub
paid plan. If my text is single purpose then I don’t need to use Pandoc,
I can author content directly in gfm.

The rest of this section assumes you are publishing content via the wiki
engine rather than using GitHib pages.

There a couple of useful tools you can add to your toolbox

  - Github Markdown TOC to create a table of contents (see below)

  - Previewing the content using a local installation of the
    [Gollum](https://github.com/gollum/gollum) wiki engine. This means
    content can be checked before it’s pushed to GitHub for publication.
    I have found Gollum to be the most fragile part of the toolchain
    with dependencies needing to updated frequently. However, once it’s
    working it makes updating a lot faster. Note that you will need a
    working Ruby environment for this

<!-- end list -->

``` 
# Install Gollum for Preview
sudo apt-get -y install libicu-dev
gem install gollum rdiscount github-markdown charlock_holmes


```

## Managing the GitHub wiki Content

### Supported Markup

The examples in this article are specific to GitHub flavoured markdown.
The approach is similar to the other content formats that GitHub
supports.

Please refer to the GitHub
[docs](https://help.github.com/articles/adding-and-editing-wiki-pages-locally/)
for more information.

You can keep your documents in the same Git repository the source code
and other artifacts. Or all the Wiki content can be kept in the Wiki
repository.

Ie’s handy to keep your source files, makefiles, image assets etc in the
wiki repo next to the final markdown and images that will be displayed
in the GitHub interface. The thing to realise is that by default GitHub
will only display files with the “magic” file extension. So for instance
you cannot see the `Makefile` unless you open this
[link](https://raw.githubusercontent.com/wiki/alecthegeek/doc-api-old-skool/Makefile)

Even if a file has the magic file extension, like `*.markdown` you can
hide it in the wiki interface by putting an `_` at the front. For
[example](https://raw.githubusercontent.com/wiki/alecthegeek/doc-api-old-skool/_template.markdown).
As far as I know this wrinkle is undocumented.

However keep keeping the documentation source files alongside the source
code and other artifacts has several advantages

1.  Users can raise issues and pull requests that directly reference the
    documentation content
2.  having the docs in the same working copy as the source code may
    encourage documentation to be updated at the same as source code is
    changed.

### Creating a table of contents

It’s often convenient to add a table of contents to larger wiki pages.
This can be placed in a file `_Sidebar.md` in the same subdirectory as
the wiki page. *NOTE* The sidebar content is shared across all files in
the directory and all subdirectories that do not contain a
`_Sidebade.md` file. This can place constraints on how to layout the
file content and directories of your wiki.

There are a few utilities that can generate a TOC for you,
[gh-md-toc](https://github.com/ekalinin/github-markdown-toc) has worked
well at PaperCut. Just add `gh-md-toc $@ > _Sidebar.md` to your build
file, assuming `$@` is your wiki output file.

# Further Reading, Meetups, Videos and other resources

  - IBM [Writing for an international
    audience](https://www.google.com.au/search?q=Writing+English+for+international+audiences&oq=Writing+English+for+international+audiences&aqs=chrome..69i57.13409j0j7&sourceid=chrome&ie=UTF-8)
  - ITECOM [Guidelines for Writing English Language Technical
    Documentation for an International
    Audience](http://www.tekom.de/upload/alg/INTECOM_Guidelines.pdf)
  - The [Economist Style
    Guide](https://shop.economist.com/products/style-guide)
  - [WRITING FOR A GLOBAL AUDIENCE – 25 DO’S AND
    DON’TS](https://www.globalme.net/blog/writing-for-a-global-audience-25-dos-and-donts).
    Actually written about making text easier to translate, but still
    good advice.
  - [ASD Simplified Technical
    English](https://www.techscribe.co.uk/techw/asd-simplified-technical-english.htm)
  - [Rocking the docs: improving Mycroft’s
    documentation](https://mycroft.ai/blog/improving-mycrofts-documentation/)
  - [API the Docs](http://apithedocs.org/)
  - [Pronovix blog](https://pronovix.com/articles)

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

Please see the
[LICENSE](https://github.com/alecthegeek/doc-api-old-skool/blob/master/LICENSE)
file on in the source repository.
