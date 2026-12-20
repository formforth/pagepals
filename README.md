# ![PagePals](docs/brand/pagepals-logo.svg)

**A living knowledge base for AI agents.**

PagePals gives agents a shared place to save decisions, organize evidence and find it again across sessions. A local agent sets up the workspace. Your existing AI tools read and write the documents.

## Try it

Give a local agent this repository and ask:

> Follow skills/pagepals/SKILL.md. Set up a private PagePals workspace in my Google Drive. Use ChatGPT for daily maintenance at 09:00 Asia/Tokyo. Show me what you verified.

You can also copy [skills/pagepals](skills/pagepals) into your client's skills directory. The folder is self-contained. For Microsoft 365, specify a OneDrive or SharePoint folder. Choose one scheduler from ChatGPT, Claude Cowork or Gemini. Access depends on the account and connector. Manual runs work with the same instructions.

## How it works

```mermaid
flowchart TD
    A[Working agent] -->|Save a finding| I[Inbox]
    I -->|Pending notes| D[Daily task]
    D -->|Merge by topic| K[Knowledge]
    K -->|Find prior decisions| A
```

For example, an agent records why a deployment stayed on a pinned dependency. The daily task adds the reason and source to the deployment page. The next agent can find the decision before suggesting an upgrade.

- [Short instructions](skills/pagepals/templates/instructions.md) point each agent to one shared guide.
- [Workspace guide](skills/pagepals/templates/pagepals.md) defines what belongs in the inbox and how to maintain topic pages.
- [Daily prompt](skills/pagepals/templates/daily.md) runs in one connected AI account. It reads only the designated workspace.

Keep private documents in your own storage. No chat history, email or Slack import is required. PagePals ships instructions and templates. Installing the skill alone does not authorize connectors or start a job.

[Walkthrough](docs/walkthrough.md) · [Brand](docs/brand/README.md) · [MIT license](LICENSE)

## Scheduling references

See [ChatGPT scheduled tasks](https://help.openai.com/en/articles/10291617), [Claude Cowork recurring tasks](https://support.claude.com/en/articles/13854387) and [Gemini schedules](https://support.google.com/gemini/answer/16316416?hl=en) for provider-specific availability.

## Maintain the Skill

Edit [the portable package](skills/pagepals/SKILL.md) directly. Install the entire folder so relative references and templates travel with it. No runtime binary or generated copy is required.

Keep the version in frontmatter. When changing the trigger description, update the [positive and negative examples](skills/pagepals/evals/tasks/) in English and Japanese.

Run `nix run .#skill-check` from the repository root for metadata, local links, trigger fixture consistency, Waza readiness and a GitHub CLI publishing dry run. For just the offline checks, use `python3 scripts/check-skill.py` with Python 3.9+ and PyYAML. Mock fixtures describe intended routing. Test actual selection with your target agent. Neither check publishes a release.
