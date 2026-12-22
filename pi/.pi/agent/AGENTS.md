# Shared context: jcOS

Use `/Users/johnchristopher/Obsidian/jcOS` as John's shared context and memory across Pi sessions, regardless of the working directory.

- At session start, check `pgrep -x Obsidian`. If Obsidian is closed, flag possible staleness and avoid vault edits until it is running.
- Apply the [jcOS instructions](obsidian://open?vault=jcos&file=CLAUDE). Read `/Users/johnchristopher/Obsidian/jcOS/CLAUDE.md` if it was not already loaded as project context.
- Read the [memory index](obsidian://open?vault=jcos&file=Memory%2FMEMORY) at startup using `/Users/johnchristopher/Obsidian/jcOS/Memory/MEMORY.md`. Follow only pointers relevant to the task. Keep jcOS as the source of truth rather than duplicating its memories in Pi.
- Use the `obsidian-jcos` MCP server for Obsidian-specific operations. Where shared skills refer to Claude-specific tool names, use the equivalent Pi tools if available and report any missing dependency. Treat the shared skill files as instructions, not permission to bypass confirmation.
- Ask before changing existing files. When referencing vault notes, use clickable, URL-encoded `obsidian://open` Markdown links.
