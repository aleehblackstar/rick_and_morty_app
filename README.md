# 📺 Rick and Morty App (Flutter)

Aplicativo mobile desenvolvido em Flutter como desafio final da Fase 5 do curso de formação Flutter da Growdev, integrando a API pública do Rick and Morty com gerenciamento de estado reativo utilizando MobX.

## 📱 Funcionalidades

- 🔍 Busca de personagens por nome ou identificador
- 📋 Visualização em lista ou grade (alternável)
- 🎨 Cor de fundo dinâmica baseada na imagem do personagem
- ♾️ Carregamento sob demanda (20 personagens por vez)
- 📄 Tela de detalhes com informações completas do personagem
- 🟢 Indicador de status (Alive, Dead, Unknown)

## ⚙️ Tecnologias utilizadas

- Flutter
- Dart
- MobX (gerenciamento de estado)
- Dio (requisições HTTP)
- Palette Generator (cor dinâmica)

## 🌐 API utilizada

- [Rick and Morty API](https://rickandmortyapi.com/)

## 📸 Demonstração

![Screenshot](screenshots/screenshot.png)

## ▶️ Como executar o projeto

```bash
# Clone o repositório
git clone https://github.com/aleehblackstar/rick_and_morty_app.git

# Acesse a pasta
cd rick_and_morty_app

# Instale as dependências
flutter pub get

# Gere os arquivos do MobX
dart run build_runner build --delete-conflicting-outputs

# Execute o projeto
flutter run
```