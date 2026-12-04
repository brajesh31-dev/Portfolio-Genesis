# Privacy

## Contents

- [Site data handling](#site-data-handling)
- [External requests](#external-requests)
- [Email](#email)
- [Storage and analytics](#storage-and-analytics)
- [Contact](#contact)

## Site data handling

BrajeshFolio serves a public static document. It has no onsite account, message submission endpoint or application database. GitHub Pages and external providers operate their own infrastructure and policies.

## External requests

| Destination | Why it is contacted |
| --- | --- |
| GitHub Pages | Serve the portfolio files |
| unpkg | Serve the version-pinned Tailwind browser runtime |
| GitHub avatar and raw content hosts | Serve the profile avatar and project screenshots |
| Unsplash | Serve decorative gallery photos |
| GitHub, the official portfolio, Instagram, X and YouTube | Open user-selected links |

The provider serving a request can receive network metadata such as IP address and user agent. Remote image tags suppress the HTTP Referer where explicitly declared. External project demos can have different data handling, including Taskora's local browser storage and SkyCast's weather lookups. Their behavior is outside the portfolio page.

## Email

The mail link uses the professionally published recipient address. A visitor's mail handler may store a draft or transmit their address and message if the visitor sends it. BrajeshFolio does not mediate or store that exchange.

## Storage and analytics

The portfolio code has no first-party cookies, local storage, session storage, device identifiers or analytics tags. Ordinary browser HTTP caching may store static responses. Repository statistics in the README are public GitHub counters and workflow results, independent of visitor tracking.

## Contact

Report an inaccurate privacy statement or unexpected request to the [maintainer](mailto:brajesh31.dev@gmail.com). See [security](SECURITY.md) for private security reporting.
