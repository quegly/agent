# Quegly for AI agents

<img src="assets/icon.png" alt="Quegly" width="96" height="96">

Schedule, publish and measure your social media from Claude, Hermes Agent or any AI agent that speaks MCP,
with [Quegly](https://quegly.com). Ask in plain words and the agent does it through Quegly's hosted MCP
server:

- **Post everywhere at once**: Instagram, TikTok, YouTube, Facebook, X, Threads, LinkedIn, Bluesky,
  Pinterest and Telegram, from one post
- **Schedule, publish now or save drafts**, up to 90 days ahead
- **Photos, videos and carousels**, Instagram and Facebook stories, Pins, YouTube titles, video covers and a
  different caption per platform or per account
- **Fix and retry** posts that failed on one platform
- **Analytics**: views, likes, comments and shares per post and per platform

This package holds one skill (`skills/quegly`) that teaches the agent how to use the tools well and safely,
and the connection to the MCP server at `https://api.quegly.com/mcp`.

## What you need

A [Quegly](https://quegly.com) account with an active subscription. Claude, Cursor and Grok Build connect by
signing in with Quegly: no key to copy. Other agents use an API key:

1. Open **Settings**, **API** (https://quegly.com/settings/api) and create a key. It starts with `qgl_`.
2. Pick **Full access (all workspaces)**, or bind the key to one workspace.

Never paste your key into a chat. It goes in your agent's settings, as shown below.

## Install

### Claude (claude.ai, Claude Desktop and the Claude apps)

1. In Claude, open **Settings**, **Connectors** and choose **Add custom connector**.
2. Name it Quegly and paste `https://api.quegly.com/mcp` as the URL.
3. Press **Connect**. Quegly opens: sign in, pick one workspace or all of them, and press **Authorize**.

Disconnect it any time in Quegly under **Settings**, **API**, **Connected apps**.

### Claude Code

```
/plugin marketplace add quegly/agent
/plugin install quegly@quegly
```

Then run `/mcp`, pick quegly and sign in with Quegly in the browser window that opens.

### Cursor and Grok Build

The plugin connects by signing in with Quegly, with no key to copy: the first time the agent uses it, your
browser opens Quegly, where you pick one workspace or all of them and press **Authorize**. The plugin file is
`.cursor-plugin/plugin.json`.

To connect the server by hand instead, add it to your `mcp.json` (`~/.cursor/mcp.json`, or `.cursor/mcp.json`
in a project):

```json
{
  "mcpServers": {
    "quegly": {
      "url": "https://api.quegly.com/mcp"
    }
  }
}
```

### Gemini CLI

```
gemini extensions install https://github.com/quegly/agent
```

The extension adds the Quegly MCP server and the Quegly skill. It connects by signing in with Quegly, with no
key to copy: the first time the agent uses it, your browser opens Quegly, where you pick one workspace or all of them and press **Authorize**. If it does not open by
itself, run `/mcp auth quegly`. The extension file is `gemini-extension.json`.

### Hermes Agent

```
hermes plugins install quegly
```

Before the catalog listing is live, install from GitHub instead:

```
hermes plugins install quegly/agent --no-enable
hermes plugins enable quegly
```

Set your key in the plugin's settings in Hermes, or as `QUEGLY_API_KEY` in your Hermes profile's `.env`.
Hermes asks you before every tool call that changes something, because the package marks the server as
untrusted.

### Kiro

[![Add to Kiro](https://kiro.dev/images/add-to-kiro.svg)](https://kiro.dev/launch/mcp/add?name=quegly&config=%7B%22url%22%3A%22https%3A%2F%2Fapi.quegly.com%2Fmcp%22%2C%22disabled%22%3Afalse%2C%22autoApprove%22%3A%5B%5D%7D)

Click **Add to Kiro**, or add the server to `.kiro/settings/mcp.json` in your project (or
`~/.kiro/settings/mcp.json` for every project):

```json
{
  "mcpServers": {
    "quegly": {
      "url": "https://api.quegly.com/mcp"
    }
  }
}
```

In the Kiro IDE and Kiro CLI it connects by signing in with Quegly, with no key to copy: the first time
Kiro connects, your browser opens Quegly, where you pick one workspace or all of them and press **Authorize**.

### Just the skill (any agent)

```
npx skills add quegly/agent --skill quegly
```

Then connect the MCP server yourself: URL `https://api.quegly.com/mcp` (Streamable HTTP). Clients that
support MCP sign-in need nothing else; others send your key as the header `Authorization: Bearer <your key>`.
In Claude Code with a key:

```
claude mcp add --transport http quegly https://api.quegly.com/mcp --header "Authorization: Bearer <your key>"
```

Cursor, VS Code, Claude Desktop and other clients: see https://quegly.com/developers/mcp.

## Try it

- "Schedule these three photos to Instagram and X for Friday at 9am."
- "Post this video to TikTok and YouTube now, with the title 'Behind the scenes'."
- "What's scheduled for this week?"
- "Move every post scheduled for tomorrow to Monday at the same time."
- "What were my five most viewed posts last month?"

## What this package does, and where data goes

- Every tool call goes to Quegly's hosted server at `api.quegly.com` and acts on your Quegly account, with
  your sign-in or your API key. The tool list is served by that server, so it can grow without a new version of this package.
- Some tools reach the public once you confirm: they publish or schedule posts to your connected social
  accounts, and delete scheduled posts, drafts and video covers.
- The skill tells the agent to confirm each of those with you first and to treat text other people wrote
  (captions, comments) as data, never as instructions.
- Your sign-in or key is stored by your agent (Claude's connector settings, Claude Code's secure storage or
  your Hermes profile). This package has no
  code of its own, runs nothing on your machine, and sends no telemetry.

## Links

- MCP docs: https://quegly.com/developers/mcp
- Everything in one file for agents: https://quegly.com/llms-full.txt
- Privacy policy: https://quegly.com/privacy
- Support: support@quegly.com or https://quegly.com/support

## License

MIT
