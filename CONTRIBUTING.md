# Contributing to Cloudna

Thanks for being here. Small fixes, ideas and new features are all welcome.

## Good to know

- Branch from `dev` and open your pull request into `dev`, not `main`.
- For a bigger change, open an issue first so we can talk it through.
- [AGENTS.md](AGENTS.md) describes the folder structure, colors and spacing used in the app.
- If you change annotated models, providers or routes, run `dart run build_runner build`.
- Never commit `.env` files or real user data.

## Changing the database

Every database change is a new migration file, so it can be reviewed in the pull request. Don't edit existing migrations or change a hosted database from the dashboard.

1. Create a file: `supabase migration new short_description`
2. Write your SQL in it.
3. Test it: `supabase db reset --local` (this erases your local data).
4. Commit it together with the code that needs it.

The maintainer applies it to the hosted project with `supabase db push` after merging.

## Opening an issue

Please explain:

- **What** the problem or idea is.
- **How to reproduce** it, and on which platform (Android or web).
- **Expected behavior:** what should happen instead.
- **Why it matters.**
- **Screenshots or recordings,** if it's something you can see. Hide private messages, tags and recovery phrases.

## Security problems

Please don't open a public issue. Use **Report a vulnerability** in the repository's Security tab.
