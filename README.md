# University Space

A home on the web for a university: its departments, programmes, courses and researchers, its research projects and publications with their citations, and Professor Drop, the University guide: an avatar that answers students, staff and visitors.

A Drupal site template of the Avatar Space family, for Drupal core and the
[Website](https://www.drupal.org/project/website) project template: Family, School,
University, Company, Organization, Club, Clinic, Dev and Test Space.

## What it gives you

- **Departments**, **programmes** (degree, duration), **courses** (code, credits, semester, lecturers), **researchers** (title, department, interests, profile links) and **research projects** (researchers, dates, funding).
- **Publications** with [Bibliography & Citation](https://www.drupal.org/project/bibcite): its reference types, citation styles (APA by default) and BibTeX import and export. The Publications tab cites each reference in the site's style.
- **Research areas** (a vocabulary) for researchers and research projects: Climate and environment, Health and medicine, Data and computing, Engineering, Education, Arts and humanities.
- **Pages** (the Webpage content type) for anything else the space wants to say, built with Display Builder, and a contact form.
- Tabs: **Dashboard** (the front page), **Programmes**, **Courses**, **Departments**, **Researchers**, **Research**, **Publications**.
- **Example content** to start from: three departments, four programmes, four courses, five researchers, three research projects and four publications. Edit them, or delete them and add your own.
- Professor Drop's chat, docked on the left: things to ask first ("Which programmes can I study here?"), the research areas as topics, quick replies, and a menu to start a new chat or show the panel wide, floating or hidden. They are the chat block's *Conversation* settings.

## Roles

- **University staff**: departments, programmes, courses, researchers, research projects and publications.
- **Faculty**: their research projects and publications (BibTeX import included), and the courses' descriptions.
- **Student**: sees the university's pages and publications and talks to Professor Drop.

## Dashboards

Each role has its dashboard, built with [Web Dashboard](https://www.drupal.org/project/webdashboard), [Webpage](https://www.drupal.org/project/webpage)
and Display Builder. The front page is the dashboard of the person who is logged in, and people land on
it after they log in. Each list shows the most pressing items first, with a date, a person or a status, and a link to all of them. Change a dashboard in *Structure > Web Dashboards*.

Every dashboard opens with the space at a glance, the *Space cards* of
[Avatar Space](https://www.drupal.org/project/avatar_space): a card for each
part of the space, with its icon, what it is for and how many of them the
person may see, which opens the list.

- **Administrator**: The space at a glance, what they may add, a welcome card, Quick tasks.
- **Content editor**: The space at a glance, a welcome card, what they may add.
- **University staff**: Research, New publications, Courses, a welcome card, what they may add.
- **Faculty**: My research projects, New publications, a welcome card, what they may add.
- **Student**: Courses, Programmes, a welcome card, New publications.

## Privacy

The space is private: people who are not signed in are asked to sign in. Everyone logs in to use the space, its
avatar and its AI: the chat is shown only to people who are logged in.

## Install

University Space installs on Drupal core 11.5 or 12, or on the [Website](https://www.drupal.org/project/website)
project template (`drupal/website`); it can also be chosen in the Drupal CMS
installer. Until its
modules have stable releases, the template comes from its development release,
so the project takes development releases (`prefer-stable` keeps the rest
stable).

On Drupal core:

```bash
composer create-project drupal/recommended-project my-space
cd my-space
composer config minimum-stability dev
composer config prefer-stable true
composer require drupal/unispace:1.0.x-dev
```

On Drupal 12, some contrib modules of the space have no Drupal 12 release
yet: take them as the Website project template does, with Composer Drupal
Lenient and Webship Patches, before the `composer require` above:

```bash
composer config --json extra.drupal-lenient.allowed-list '["drupal/ai_provider_anthropic","drupal/ai_provider_openai","drupal/field_group","drupal/gemini_provider","drupal/grok","drupal/smart_trim","drupal/webform"]'
composer require mglaman/composer-drupal-lenient webship/patches
```

Then install Drupal with the Minimal profile (in the browser, or on Drupal
11.5 with Drush 13: `composer require drush/drush:^13` and
`vendor/bin/drush site:install minimal`) and apply the template with
Drupal's own command line:

```bash
vendor/bin/dr recipe:apply ../recipes/unispace
```

On Website, choose **University Space** among the site templates of the Webship
installer, or install it from the command line:

```bash
composer create-project drupal/website my-space
cd my-space
composer require drupal/unispace:1.0.x-dev
vendor/bin/drush site:install webship installer_site_template_form.add_ons=unispace
```

The recipe path of `recipe:apply` is relative to the Drupal root (`web/`).

The site opens in Default Admin, Drupal core's administration theme, front
and back, in the university's colors and logo, with the Navigation sidebar and Professor Drop's chat docked beside it on
every page (on a phone, in the page).

## Professor Drop, the University guide

Professor Drop, the university's drop of Avatar Space (a friend of the Druplicon in a big graduation cap, as a male or a female), is the face, voice and eyes of the Drupal AI chatbot (DeepChat
with the Avatar chat processor of [AI Avatar](https://www.drupal.org/project/ai_avatar)).
Its mind is the site's default Drupal AI chat model: choose a provider and a
model in *Configuration » AI » AI Settings* (or pick one on the avatar's page
at *Structure » Avatars*). It answers formally and accurately, cites publications in APA style, and refers people to the office responsible for admissions, grades and fees.

- It speaks its answers with a browser voice, listens when the person holds
  the microphone button, and can see through a camera only when the person
  turns it on and presses *Look*; nothing is recorded.
- It can fly over the page and point at a menu link or a heading it talks
  about.
- It keeps short notes about the people it knows; they wait for review at
  *Content » Avatar memories* before it uses them, and they expire.

## Demo content

The template comes with a small university to try it with: six departments
(Computer Science, Environmental Science, Education, the Business School,
Medicine and Health, Engineering), ten programmes from bachelor to doctorate,
twelve courses with their codes, credits, semesters and lecturers, research
projects, and the faculty: professors, associate and assistant professors,
lecturers and a postdoc.

Test users, with no password: log in as one with `vendor/bin/dr user:login --name=NAME`, or set a
password first. Delete them, or block them, before the university goes live.

- Faculty: `elena.rossi`, `samir.haddad`, `grace.okafor`, `noor.aziz`,
  `paul.meyer`, `sara.lindqvist`, `omar.farouk`, `hana.ito`, `liam.walsh`, …
- Students: `maya.haddad`, `jonas.berg`, `amira.saleh`, `kofi.mensah`,
  `elif.demir`, `lucas.silva`
- University staff: `rana.odeh`, `peter.novak`

## AI providers

The guide's chat needs one chat provider of Drupal AI. The template brings
these with Composer, and installs none of them, so pick one under
*Extend* (or `vendor/bin/dr ex:install <module>`), add its key under *Configuration > System >
Keys*, and choose its models under *Configuration > AI > AI Default Settings*:

- amazee.io (`ai_provider_amazeeio`)
- Anthropic (`ai_provider_anthropic`)
- OpenAI (`ai_provider_openai`)
- Google Gemini (`gemini_provider`)
- Grok from xAI (`grok`)
- A command line tool on the server, such as Claude Code, Codex or Gemini CLI
  (`ai_provider_cli`), for a local or private site

## The guide's voice

The guide speaks with the ElevenLabs voice "Rajab Natshah - Tech Explainer"
(`elevenlabs`, a text to speech provider of Drupal AI), and moves its mouth
with it. Its key is the Key module's `elevenlabs` key, read from the
`ELEVENLABS_API_KEY` environment variable, so no key is kept in configuration;
it must be a key of the ElevenLabs account the voice belongs to. Without a
key, or when ElevenLabs fails, the guide speaks with the browser's voice.
Change the voice, or turn it off, under *Drupal AI voice* on the avatar's
settings.

## Requirements

Drupal core 11.5 or 12, or the [Website](https://www.drupal.org/project/website) project template;
[Drupal AI](https://www.drupal.org/project/ai),
[Avatar](https://www.drupal.org/project/avatar), [AI Avatar](https://www.drupal.org/project/ai_avatar),
[Avatar Space](https://www.drupal.org/project/avatar_space), [Web Dashboard](https://www.drupal.org/project/webdashboard),
[Display Builder](https://www.drupal.org/project/display_builder) and [Bibliography & Citation](https://www.drupal.org/project/bibcite).

## Sponsor

This project is free and open source. If it helps your team, please [sponsor Webship](https://webship.co/sponsor). Sponsorship keeps the Webship projects working with every new Drupal release.
