# CONTEXT.md format

A glossary, alphabetised, one entry per domain term:

```markdown
# Context

## Order

A customer's confirmed intent to purchase. Created at checkout; immutable
once Fulfilled. _Not_ a Cart (pre-checkout) or an Invoice (billing view).

- **Avoid**: "purchase", "transaction" (overloaded).
- Relationships: has many Line Items; belongs to one Customer.
```

Rules: definition first, in domain language; disambiguate from neighbours; name terms to avoid; relationships as a short list. No implementation details, file paths, or code.
