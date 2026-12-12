# Report issues and share feedback

Use GitHub Issues to ask a question, report a problem, or propose a prompt. Maintainers review proposals and submit changes through pull requests. Check for an [existing issue](https://github.com/codegress-com/agent-prompts/issues) before creating one.

| What you need | What to include |
| --- | --- |
| [Ask a question](https://github.com/codegress-com/agent-prompts/issues/new?template=question.yml) | The entry, the task, and where you got stuck. |
| [Report a problem](https://github.com/codegress-com/agent-prompts/issues/new?template=bug.yml) | The entry, assistant and model if relevant, and a synthetic example showing the expected and actual output. |
| [Suggest or improve a prompt](https://github.com/codegress-com/agent-prompts/issues/new?template=feature.yml) | The task, required inputs and tools, expected result, and source or attribution for adapted material. |

Write in English and use synthetic examples. Share only material you can distribute under the [MIT License](LICENSE). Follow the [security policy](SECURITY.md) for private reporting.

## Maintainer workflow

1. Start from the latest `main` on a topic branch and open a pull request.
2. Use the [prompt template](templates/prompt.md) for new entries. Use a short lowercase, hyphenated filename as the stable ID and add the entry to the [catalog](README.md).
3. Review the input, expected output, and tool requirements. Describe any actions that modify files, contact external services, or otherwise have side effects. Use `status: example` for illustrative entries. Use `status: verified` only with a recorded assistant or client, model, test date, and scenarios.
4. Run `make verify` and record what you checked in the pull request. The command checks catalog structure with Ruby's standard library. For behavioral verification, run the prompt with synthetic data in the stated assistant.
5. Resolve review conversations and wait for **Required CI** to pass before squash-merging.
