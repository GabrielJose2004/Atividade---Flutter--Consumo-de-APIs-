# 📱 Exercício 4.1 - Consumo de API (GET) no Flutter

Este projeto consiste em um aplicativo desenvolvido em Flutter para realizar o consumo de uma API REST pública (JSONPlaceholder), realizando a desserialização de dados complexos (estruturas de endereços e coordenadas) e apresentando-os em uma interface moderna baseada em **Material 3**.

---

## 🎨 Funcionalidades

- **Consumo de API HTTP**: Requisições assíncronas assentes no pacote oficial `http`.
- **Desserialização JSON Segura**: Conversão de mapas aninhados em objetos Dart fortemente tipados (`UserModel`, `AddressModel`, `GeoModel`) contendo fallbacks para segurança de valores nulos.
- **UI Responsiva & Moderna (Material 3)**:
  - Exibição em lista utilizando cards estilizados com bordas sutis.
  - Avatares coloridos gerados dinamicamente com as iniciais do nome do usuário.
  - Indicador visual de carregamento (`CircularProgressIndicator`) e tratamento visual de erros de conexão.
- **Folha de Detalhes (Modal Bottom Sheet)**: Ao tocar em um usuário da lista, uma folha deslizante com cantos arredondados surge exibindo informações detalhadas organizadas por categorias:
  - **Contato**: E-mail, Telefone e Website.
  - **Localização**: Rua, Suite, Cidade e CEP.
  - **Coordenadas Geográficas**: Latitude e Longitude formatadas em blocos monoespaçados.

---

## 🏗️ Arquitetura do Projeto

A organização segue uma estrutura em camadas (padrão baseado em MVC/Repository), garantindo manutenibilidade e separação de responsabilidades:

```
lib/
├── models/
│   └── user_model.dart           # Modelos de dados (UserModel, AddressModel, GeoModel)
├── repository/
│   └── user_repository.dart      # Serviço responsável pelo consumo HTTP e parse JSON
├── views/
│   └── lista_usuarios.dart       # Tela com lista e modal bottom sheet de detalhes
└── main.dart                     # Inicialização do app e tema Material 3
```

---

## 🛠️ Dependências Utilizadas

- [http (v^0.13.5)](https://pub.dev/packages/http): Cliente HTTP para realizar requisições REST.

---

## 🚀 Como Executar o Projeto

1. Certifique-se de possuir o Flutter instalado e configurado em sua máquina (`flutter doctor`).
2. Clone o repositório ou navegue até o diretório do projeto:
   ```bash
   cd Atividade---Flutter--Consumo-de-APIs-
   ```
3. Instale as dependências declaradas:
   ```bash
   flutter pub get
   ```
4. Execute o projeto no emulador, dispositivo físico ou navegador de sua preferência:
   ```bash
   flutter run
   ```
