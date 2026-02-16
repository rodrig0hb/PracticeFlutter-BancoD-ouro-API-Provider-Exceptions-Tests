# 🏦 Banco D'Ouro - Sistema de Gestão de Contas

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Status](https://img.shields.io/badge/Status-Conclu%C3%ADdo-success?style=for-the-badge)

<p align="center">
  <img src="app.png" width="1046">
</p> 

O **Banco D'Ouro** é uma aplicação robusta de gestão bancária desenvolvida em Flutter. O projeto foi construído como um consolidado de conhecimentos da trilha mobile da Alura, focando em arquitetura, consumo de APIs externas (GitHub Gist), persistência local e testes automatizados.

---

## 📱 Funcionalidades

### 🔐 Autenticação Restrita
* **Login de Gerente:** Sistema focado no perfil administrativo. 
* **Segurança:** Autenticação via `Provider` que valida credenciais em um banco de dados local (DAO). 
* **Acesso Controlado:** Cadastro de usuários desabilitado na interface para garantir que apenas administradores pré-definidos acessem o sistema.

### 📊 Gestão de Contas (Home)
* **Listagem Dinâmica:** Visualização de todas as contas cadastradas consumindo uma API hospedada no GitHub Gist.
* **Refresh Progressivo:** Atualização dos dados através do gesto *pull-to-refresh*.
* **Cadastro de Contas:** Modal intuitivo para adicionar novas contas com categorias: `Standard`, `Gold`, `Platinum` e `Black`.
* **Logout Seguro:** Botão dedicado na AppBar para encerramento de sessão.

### 💳 Detalhes e Operações (Account Screen)
* **Header Customizado:** Visualização de saldo com gradientes personalizados.
* **Atividades Recentes:** Monitoramento de entradas/saídas e indicador de limite de gastos (LinearProgressIndicator).
* **Educação Financeira:** Dicas de economia baseadas no perfil de gastos.
* **Ações Rápidas:** Cards para Depósito, Transferência e Leitura de QR Code.
* **Gamificação:** Sistema de pontos e objetivos para o correntista.

---

## 🛠️ Arquitetura e Técnica

O projeto utiliza uma estrutura organizada para facilitar a manutenção e escalabilidade:

* **Gerenciamento de Estado:** `Provider` para autenticação e fluxo de dados.
* **Integração com API:** Uso do pacote `http` para realizar requisições autenticadas via Token a um Gist do GitHub.
* **Persistência:** Banco de dados local para credenciais de acesso.
* **Tratamento de Erros:** Camada de `Exception` dedicada para tratar falhas em transações e rede.
* **Lógica de Negócio:** Helper especializado para cálculo de taxas bancárias diferenciadas por tipo de conta.

### Estrutura de Pastas Principal
```text
assets/
 └── images/           # Contém banners, logos e ícones
integration_test/      # Contém teste de fluxo completo
lib/
 ├── dao/              # Contém Objeto de Acesso a Dados de usuários e senha (Local)
 ├── exceptions/       # Contém arquivo de tratamento de exceções para transações
 ├── helpers/          # Contém arquivo de auxílio a diferenciação de taxas aplicadas por tipo de conta
 ├── models/           # Contém modelos de conta, transações e usuários
 ├── providers/        # Contém provider de autenticação
 ├── services/         # Contém integração com API para adicionar e deletar contas, autenticar login e fazer transações
 ├── ui/               # Interfaces do usuário
     ├── styles/           # Componentes reutilizáveis de estilização (Account Actions, Points, Box Cards, Color Dot, Content Division, My Theme e Recent Activity)
     ├── widgets/          # Componentes reutilizáveis (Account, Add Account Modal e Header Account)
     ├── account_screen.dart # Tela de utlização de contas
     ├── home_screen.dart    # Tela de gerenciamento de lista de contas
     └── login_screen.dart   # Tela de login de usuários
 └── main.dart               # Main do app
```
### 🧪 Testes

Este projeto preza pela confiabilidade, contando com uma cobertura completa de testes:

* **Testes de Unidade:** Validação das regras de negócio e cálculo de taxas.
* **Testes de Widget:** Garantia de que os componentes de UI renderizam corretamente.
* **Testes de Integração:** Fluxos completos (Login -> Home -> Account) simulando o uso real.

### 🚀 Tecnologias e Dependências

As principais bibliotecas utilizadas foram:

* **Provider:** Gerenciamento de estado.
* **HTTP:** Comunicação assíncrona com API.
* **UUID:** Geração de identificadores únicos para novas contas.
* **Mockito & Build_runner:** Para criação de mocks nos testes.

---

## 🎨 Layout

O App segue uma paleta de cores premium (Dourado/Escuro), utilizando `LinearGradient` e `BoxCards` para uma experiência moderna e limpa.

---

## 📝 Como executar o projeto

1.  Certifique-se de ter o ambiente **Flutter** configurado.
2.  Clone o repositório.
3.  No terminal, instale as dependências:
    ```bash
    flutter pub get
    ```
4.  Para rodar o projeto:
    ```bash
    flutter run
    ```
5.  Para rodar os testes:
    ```bash
    flutter test
    ```