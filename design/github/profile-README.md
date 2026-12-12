<p>
  <a href="https://lehmora.com/en/"><img src="https://lehmora.com/og-en.png" alt="Lehmora Labs: we keep the books for tontines and schools, never their money." width="100%"></a>
</p>

# Lehmora Labs

Software engineering studio based in Douala, Cameroon.

For tontines and schools, our products record who owes what, since when, and who confirmed each payment. The money itself never passes through us: members pay the beneficiary over Mobile Money, families pay the school directly.

## Products

| Product | What it does | Holds money? | Status |
| --- | --- | --- | --- |
| [Tallyno](https://tallyno.com) | Tontines and group expenses | No. Members pay each other over Mobile Money. | In production |
| [Famsub](https://famsub.com) | Digital subscription sharing between individuals | Yes. 30 days in escrow, refundable within 7 days. | In production |
| Payskool | School fee collection, for schools | No. Families pay the school directly. | In development |

## How we build

- The rules of a tontine are enforced by code: Tallyno's engine documents 17 invariants.
- NestJS and PostgreSQL on the backend, Flutter on mobile with our own design system, Nuxt and Next.js on the web.
- Nine architecture decisions were written down before provisioning a single server. They are public, with their reasons and their cost, in our [engineering notes](https://lehmora.com/en/engineering/).

Most of our repositories are private.

## Contact

[hello@lehmora.com](mailto:hello@lehmora.com) · [lehmora.com](https://lehmora.com/en/) · [Version française](https://lehmora.com/)
