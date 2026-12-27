# 🧸 ARA 5442 · Cronista · Brinquedos Educativos

[![CI](https://github.com/allyxzs/ara5442/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5442/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5442/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5442/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5442/)

## Sobre
Agent local-first e trilíngue para **Brinquedos Educativos** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 🧸 Fundamentos de brinquedos educativos
- 🧸 Plano semanal de brinquedos educativos
- 🧸 Checklist de brinquedos educativos
- 🧸 Notas de brinquedos educativos

## Print
![ARA 5442 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5442 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5442.cr` with specs in `spec/ara5442_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
