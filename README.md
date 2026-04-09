# Antigravity Safe 🐧⚡

Um repositório de infraestrutura pessoal para instalar, otimizar e blindar a IDE **Google Antigravity** no Arch Linux. Desenvolvido com foco em **Platform Engineering, performance e resiliência**.

## 🏗️ Por que isso é necessário?

O Google Antigravity utiliza o framework Electron com módulos nativos massivos de IA. No Linux, isso gera dois problemas clássicos:
1. **Picos de CPU (Zombie Processes):** Subprocessos de agentes que não são terminados ao fechar a janela.
2. **Crash Dumps Gigantes:** Falhas de OOM (Out of Memory) que inundam o `systemd-coredump` e lotam o disco `/`.

## 🛠️ A Solução (ArchOps)

Este repositório fornece um ambiente seguro usando ferramentas nativas do Linux:
* **Systemd CGroups (`systemd-run`):** Encapsula a IDE em um escopo efêmero. Quando a IDE fecha, a árvore inteira do CGroup é destruída, aniquilando qualquer zumbi.
* **Ulimit Tuning:** Corta o `core_pattern` exclusivamente para este processo.
* **Wayland Native:** Injeta as flags corretas do Chromium para aceleração via GPU (Ozone) no Hyprland/Sway.

## 🚀 Como instalar

Você pode aplicar essas configurações de duas formas:

### Opção 1: Via Shell Script (Recomendado)
Faz o *symlink* dos arquivos deste repositório para o seu sistema. Assim, atualizações no git refletem na sua máquina.

```bash
./install.sh
```

### Opção 2: Via Ansible
Para automação declarativa completa.

```bash
ansible-playbook ansible/setup-antigravity.yml
```
