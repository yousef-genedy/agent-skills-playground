# agent-skills-playground

Small repo for trying out the [Agent Skills](https://agentskills.io) standard in skill registries such as LiteLLM Skills Hub and Langfuse Skill Management.

## Skills

| Skill | Description |
| --- | --- |
| [spring-boot-pr-review](./skills/spring-boot-pr-review) | Review a Java / Spring Boot PR or diff for correctness, transactions, concurrency, API compatibility and tests. |

## Layout

```
skills/
  spring-boot-pr-review/
    SKILL.md              # required: name + description frontmatter, then instructions
    references/checklist.md
    scripts/changed-files.sh
```

## Use with Claude Code

```bash
git clone https://github.com/<owner>/agent-skills-playground.git
mkdir -p ~/.claude/skills
cp -r agent-skills-playground/skills/spring-boot-pr-review ~/.claude/skills/
```
