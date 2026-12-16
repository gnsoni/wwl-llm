# Working with LLMs

This project contains three related resources for working with AI coding
assistants:

- [skills](./skills/README.md) contains reusable task guides for compatible
  coding assistants, including GitHub Copilot CLI.
- [skill-builder](./skill-builder/README.md) contains an optional tool for
  downloading and refreshing selected skills in the `skills` folder.
- [ollama-make](./ollama-make/README.md) contains the Ollama setup for a
  customized assistant named **Codewriter**.

## Use them independently or together

You can use the skills already in the project without running the builder or
using Ollama. Follow [the skills guide](./skills/README.md) to install them in
a compatible coding assistant.

Use the builder only when you want to download or refresh upstream skills; see
its [guide](./skill-builder/README.md). Codewriter can also be created and run
on its own using the [Ollama guide](./ollama-make/README.md).

To use Codewriter and the skills together, use a coding assistant that
supports both skills and local Ollama models. Configure the assistant to use
Codewriter and install the skills separately. Running a model in Ollama alone
does not automatically load the skills.
