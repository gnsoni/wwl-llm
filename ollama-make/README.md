# Codewriter for Ollama

This folder contains an Ollama setup file named `codewriter`. It creates a
local assistant called **Codewriter** using Gemma 4 12B, with coding-focused
instructions and response settings.

This does not train a new AI model. It creates a named Ollama model setup based
on Gemma 4 12B. You can use it without the skills in the `skills` folder.

## Create and run Codewriter

You need Ollama installed. In PowerShell, from the main project folder, run:

```powershell
ollama pull gemma4:12b
ollama create codewriter -f .\ollama-make\codewriter
ollama run codewriter
```

The first command downloads the base model if it isn't already installed. The
second creates Codewriter from the setup file. The last starts a conversation
with it.

## Using it with the skills

Ollama alone does not load the project's skills. To use both, choose a coding
assistant that supports local Ollama models and skills, configure it to use
Codewriter, and install the skills separately. See the [project overview](../README.md)
and [skills guide](../skills/README.md).

## Resource note

Codewriter allows a large conversation context. Long conversations can use
more memory, so start a new conversation if your computer is running low on
resources.
