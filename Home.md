LCA 2018 -- Using old school Free tools to easily publish developer docs
========================================================================

This article was originally presented at Linux Conf AU 2018 on the
Developer's Miniconf session

    API developers need to frequently push good quality documents to their users.
    Just throwing an API specification onto a website if not good enough and will
    make life very hard for your community.

    This article will focus on how to create and publish documentation quickly and
    easily as part of the development process. Using free tools and hosting services,
    plus some time to set up a docs "build" system you can make edits fast and easy,
    so that the documentation is more likely to be kept up to date and be useful.

API developers need to frequently publish good quality documents to
their users. Just throwing an API specification onto a website, maybe
with a coouple of simple examples from your unit tests, will confuse
your community and make their life harder. Result? Fewer people using
your API and more work to support people who are using your API
incorrectly.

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
---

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
3.  The perceived quality of your solution is higher

Who
---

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
    frequently updated information

Now we have a landscape we can start to look at what we need to create

What
----

Good quality documentation needs to include a variety of material to
make complex details easier to understand. For instance

-   Pictures and diagrams
-   Complete example solutions
-   Sample code
-   Textual explanations
-   Generated API documentation (for instance output from the `javadoc`
    utility)

I have listed these items in a specific order that I feel they need to
be used.

-   A picture is worth a thousand words
-   Complete solutions provide context and show, in a concrete manner,
    how the various features together work together
-   Small code samples can emphasise specific technicalities
-   Textual explanations can fill in the details and provide additional
    information
-   API documentation provides the back up reference material
