# 📦 Estrutura Completa do Projeto - Exercício 4.1

## 🗂️ Árvore de Diretórios

```
flutter_api_consumo/
│
├── 📄 pubspec.yaml
│   └─ Dependências do projeto
│      ├─ flutter
│      └─ http: ^0.13.5
│
├── 📁 lib/
│   │
│   ├── 📁 models/
│   │   └── 📄 user_model.dart
│   │       └─ Class UserModel com factory fromJson()
│   │
│   ├── 📁 repository/
│   │   └── 📄 user_repository.dart
│   │       └─ Class UserRepository com fetchUsers()
│   │
│   ├── 📁 views/
│   │   └── 📄 lista_usuarios.dart
│   │       └─ Class UserListView com FutureBuilder
│   │
│   └── 📄 main.dart
│       └─ MyApp e ponto de entrada
│
├── 📁 test/
│   └── 📄 widget_test.dart (opcional)
│
└── 📚 Documentação/
    ├── 📄 README.md (Este arquivo)
    ├── 📄 ARQUITETURA.md
    ├── 📄 ANALISE_CODIGO.md
    └── 📄 EXEMPLOS_PRATICOS.md
```

---

## 📋 Arquivos Criados

### 1. **pubspec.yaml** (41 linhas)
```
✓ Configuração do projeto
✓ Versão: 1.0.0
✓ SDK: >=3.0.0 <4.0.0
✓ Dependência: http ^0.13.5
✓ Material Design habilitado
```

### 2. **lib/models/user_model.dart** (29 linhas)
```
✓ Class UserModel
✓ 6 atributos (id, name, email, username, phone, website)
✓ Constructor com required
✓ Factory method fromJson()
```

### 3. **lib/repository/user_repository.dart** (25 linhas)
```
✓ Class UserRepository
✓ URL base da API
✓ Método fetchUsers() async
✓ HTTP GET com validação de status
✓ JSON deserialization
✓ Exception handling
```

### 4. **lib/views/lista_usuarios.dart** (64 linhas)
```
✓ Class UserListView (StatelessWidget)
✓ Scaffold com AppBar
✓ FutureBuilder com 3 estados
✓ ListView.builder dinâmico
✓ ListTile com interatividade
✓ SnackBar ao tocar item
```

### 5. **lib/main.dart** (20 linhas)
```
✓ Função main()
✓ Class MyApp
✓ MaterialApp configurado
✓ Tema com Material Design 3
✓ Home: UserListView
```

---

## 🎯 Funcionalidades Implementadas

| Funcionalidade | Status | Arquivo |
|---|---|---|
| Requisição HTTP GET | ✅ | user_repository.dart |
| Desserialização JSON | ✅ | user_model.dart |
| Tratamento de Erros | ✅ | user_repository.dart |
| Loading State | ✅ | lista_usuarios.dart |
| Error State | ✅ | lista_usuarios.dart |
| Success State | ✅ | lista_usuarios.dart |
| Lista Dinâmica | ✅ | lista_usuarios.dart |
| Interatividade (tap) | ✅ | lista_usuarios.dart |
| UI Responsiva | ✅ | lista_usuarios.dart |

---

## 🔧 Dependências Utilizadas

```dart
// dart:convert
jsonDecode()        // Descodificar JSON string
jsonEncode()        // Codificar objeto em JSON

// package:http
http.get()          // Requisição GET
http.post()         // Requisição POST (não usado neste exercício)
Uri.parse()         // Parser de URL

// package:flutter
StatelessWidget     // Widget sem estado
Scaffold           // Estrutura de tela
AppBar             // Barra superior
FutureBuilder      // Gerencia Future
ListView.builder   // Lista dinâmica
ListTile           // Item de lista
CircularProgressIndicator  // Loading spinner
SnackBar           // Notificação na tela
```

---

## 📊 Linhas de Código

```
pubspec.yaml                    41 linhas
lib/models/user_model.dart      29 linhas
lib/repository/user_repository  25 linhas
lib/views/lista_usuarios.dart   64 linhas
lib/main.dart                   20 linhas
────────────────────────────────────────
TOTAL                          179 linhas
```

---

## 🚀 Passo a Passo para Executar

### 1. Criar novo projeto Flutter
```bash
flutter create flutter_api_consumo
cd flutter_api_consumo
```

### 2. Instalar dependências
```bash
flutter pub get
# ou
flutter pub add http
```

### 3. Criar estrutura de pastas
```bash
mkdir lib/models
mkdir lib/repository
mkdir lib/views
```

### 4. Copiar os arquivos
- Copiar conteúdo de cada arquivo para seu local respectivo

### 5. Executar aplicação
```bash
flutter run
```

### 6. Testar em dispositivo/emulador
```bash
flutter run -v   # Com verbosidade
```

---

## 📱 Interface da Aplicação

```
┌─────────────────────────────────────┐
│ ◄ Lista de Usuários                 │ ← AppBar
├─────────────────────────────────────┤
│  ⊙ Leanne Graham                    │ ← ListTile 1
│      Sincere@april.biz              │
├─────────────────────────────────────┤
│  ⊙ Ervin Howell                     │ ← ListTile 2
│      Shanna@melissa.tv              │
├─────────────────────────────────────┤
│  ⊙ Clementine Bauch                 │ ← ListTile 3
│      Nathan@yesenia.net             │
├─────────────────────────────────────┤
│  ⊙ Patricia Lebsack                 │ ← ListTile 4
│      Julianne.OConner@kory.org      │
├─────────────────────────────────────┤
│  ⊙ Chelsey Dietrich                 │ ← ListTile 5
│      Lucio_Hettinger@annie.ca       │
├─────────────────────────────────────┤
│         (scrollable)                 │
│         ...                          │
└─────────────────────────────────────┘

Ao tocar em um item:
┌──────────────────────────┐
│  Usuário: Leanne Graham  │ ← SnackBar
└──────────────────────────┘
  (desaparece após 4 segundos)
```

---

## 🎓 Conceitos Aprendidos

### Nível 1 - Básico
- [x] Estrutura de um projeto Flutter
- [x] Widgets (Scaffold, AppBar, ListView)
- [x] HTTP GET request
- [x] JSON parsing

### Nível 2 - Intermediário
- [x] Arquitetura em camadas (MVC-like)
- [x] Repository Pattern
- [x] Async/Await
- [x] FutureBuilder
- [x] Error handling

### Nível 3 - Avançado
- [x] Factory constructors
- [x] Generics (FutureBuilder<T>)
- [x] State management (snapshot)
- [x] HTTP status codes
- [x] JSON deserialization

---

## ✅ Validação Final

Ao executar a aplicação, verifique:

- [ ] Aplicação inicia sem crashes
- [ ] AppBar "Lista de Usuários" é visível
- [ ] Loading spinner aparece inicialmente
- [ ] 10+ usuários são carregados
- [ ] Nome e email de cada usuário são exibidos
- [ ] Toque em um item mostra SnackBar
- [ ] Sem mensagens de erro no console
- [ ] Dados aparecem rapidamente (< 3 segundos)
- [ ] Sem valores nulos ou vazios inesperados
- [ ] Lista é scrollável se necessário

---

## 🔗 Fluxo de Dados Simplificado

```
┌──────────────────┐
│   main.dart      │
│   runApp(MyApp)  │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  MyApp (Home)    │
│  UserListView    │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│ FutureBuilder    │
│ future: fetch... │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  UserRepository  │
│  fetchUsers()    │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  HTTP GET        │
│  jsonplaceholder │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  JSON Response   │
│  [user1, user2]  │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  fromJson()      │
│  UserModel[]     │
└────────┬─────────┘
         │
         ▼
┌──────────────────┐
│  ListView        │
│  Display Users   │
└──────────────────┘
```

---

## 🎯 Próximos Passos (Desafios)

1. **Adicionar filtro/busca** de usuários
2. **Implementar refresh** (pull-to-refresh)
3. **Paginar** os resultados
4. **Adicionar detalhes** do usuário em nova tela
5. **Implementar cache** local
6. **Adicionar testes** unitários
7. **Melhorar UI** com cards e animações
8. **Implementar favoritos** localmente

---

## 📚 Recursos Adicionais

- [Documentação Flutter HTTP](https://pub.dev/packages/http)
- [JSONPlaceholder API](https://jsonplaceholder.typicode.com)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter State Management Guide](https://flutter.dev/docs/development/data-and-backend/state-mgmt/intro)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

---

## 📞 Suporte

**Dúvidas frequentes:**

**P: Por que usar Repository Pattern?**
R: Abstração da fonte de dados, facilita testes e manutenção

**P: FutureBuilder vs StreamBuilder?**
R: FutureBuilder para uma única operação, StreamBuilder para múltiplas

**P: Como adicionar timeout?**
R: `response.timeout(Duration(seconds: 10))`

**P: Como adicionar headers?**
R: `http.get(uri, headers: {'Content-Type': 'application/json'})`

---

## 🏆 Conclusão

Você implementou com sucesso um exemplo completo de consumo de API em Flutter seguindo:

✅ **Princípios SOLID**
✅ **Padrões de Arquitetura**
✅ **Boas Práticas**
✅ **Código Limpo**

**Parabéns! 🎉**

---

**Exercício 4.1 - Busca de Dados API**  
**Prof. Ms. Raphael Lopes de Souza**  
**Flutter - Consumo de API**
