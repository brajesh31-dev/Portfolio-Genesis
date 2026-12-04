# Personalization and project evidence

## Contents

- [Profile source](#profile-source)
- [Public claims](#public-claims)
- [Project catalogue](#project-catalogue)
- [Change procedure](#change-procedure)
- [External links and contact](#external-links-and-contact)
- [Evidence gaps](#evidence-gaps)

## Profile source

The visible profile in [index.html](../index.html) is the site content source. Its embedded Person JSON-LD mirrors the indexable identity fields. The page renders identity and contact information immediately through HTML. Maintaining the few mirrored fields by review keeps the static document independent of a separate data request.

```mermaid
flowchart LR
    GitHub[Public GitHub profile] --> Review[Review public claims]
    Portfolio[Official portfolio] --> Review
    Demos[Repositories, screenshots and demos] --> Review
    Review --> HTML[Visible portfolio HTML]
    Review --> JSON[Inline JSON-LD]
    Review --> Docs[Evidence and provenance documentation]
```

## Public claims

| Field | Displayed value | Evidence |
| --- | --- | --- |
| Identity | Brajesh Kumar, current handle `brajesh31-dev` | [GitHub profile](https://github.com/brajesh31-dev) |
| Previous alias | `brajesh31` | Maintainer-supplied identity and [official portfolio domain](https://brajesh31.com/) |
| Professional focus | AI engineering, full-stack development, developer tooling and automation | [Profile README](https://github.com/brajesh31-dev/brajesh31-dev) |
| Institution | G.L. Bajaj Group of Institutions | [Public GitHub biography](https://github.com/brajesh31-dev) |
| Experience | Full-stack development at Arexa and community leadership at BharatXR | [Official portfolio](https://brajesh31.com/) |
| Open source | Social Summer of Code and Open Source Connect India | [Official portfolio](https://brajesh31.com/) |
| Technologies | React, TypeScript, JavaScript, Vite, Tailwind CSS, Python and Git | [Official portfolio experience](https://brajesh31.com/) |
| Profile image | Public GitHub avatar depicting a hiker | [Avatar source](https://avatars.githubusercontent.com/u/196661072?v=4) |
| Professional email | `brajesh31.dev@gmail.com` | [Official portfolio contact section](https://brajesh31.com/) |
| Writing | Medium articles linked by the public profile | [Profile README](https://github.com/brajesh31-dev/brajesh31-dev) |
| Social accounts | Brajesh Kumar on Instagram and X | [Instagram](https://www.instagram.com/_brajesh31/) and [X](https://x.com/lord_Brajesh), both linked from the raw profile README |
| Video channel | Life Between Commits | [YouTube](https://www.youtube.com/@lifebetweencommit), linked from the raw profile README |

The institution field establishes a public affiliation. It does not establish a degree, completion date or enrollment status.

## Project catalogue

| Project | Scope and stack | Source and documentation | Live page |
| --- | --- | --- | --- |
| EduNexus | Student management console written in C++17 with a browser roster demo in JavaScript | [EduNexus](https://github.com/brajesh31-dev/EduNexus) | [Roster demo](https://brajesh31-dev.github.io/EduNexus/) |
| Taskora | Browser task list that persists tasks in local storage. HTML, CSS and JavaScript | [Taskora](https://github.com/brajesh31-dev/Taskora) | [Task list](https://brajesh31-dev.github.io/Taskora/) |
| SkyCast | React city weather lookup using OpenWeather | [SkyCast](https://github.com/brajesh31-dev/SkyCast) | [Weather app](https://brajesh31-dev.github.io/SkyCast/) |

Each status label describes the observed availability of a public demo. It does not claim ongoing development, production readiness or feature completeness. Each card uses an actual image from that project's repository. The primary branch URLs may change independently of BrajeshFolio.

```mermaid
flowchart LR
    Repository[Public project repository] --> Screenshot[Project documentation screenshot]
    Repository --> Facts[Verified scope and stack]
    Demo[Public deployment] --> Status[Observed demo availability]
    Screenshot --> Card[Static project card]
    Facts --> Card
    Status --> Card
    Repository --> Readme[Scheduled README status]
```

## Change procedure

1. Read the public profile, project repository or official portfolio.
2. Capture the page URL and specific publicly stated detail.
3. Check external project pages and screenshot responses, including content type.
4. Update the card title, description, stack, description of the image and destination together.
5. Keep the page title and Person metadata consistent if identity changes.
6. Update this evidence table and revalidate the page and links.
7. Review authorization before embedding or redistributing new assets.

## External links and contact

GitHub, the official portfolio, Instagram, X and YouTube links leave the site in the same tab. The mail link hands the address to the device's configured email handler. There are no form fields or embedded social widgets. The visible email address is deliberately public and is separate from local commit attribution.

## Evidence gaps

A public résumé URL and specific degree details were unavailable from the inspected sources. The raw profile README references two different LinkedIn URLs, neither of which could be independently validated. Some projects supplied for consideration lacked reachable first-party repositories or independently checkable implementation details. The project catalogue is limited to the three public repositories and working demos listed above.

See [privacy](../PRIVACY.md) for browser requests and [SEO](seo.md) for canonical identity updates.
