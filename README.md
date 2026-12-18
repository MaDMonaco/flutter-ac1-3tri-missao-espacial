# 🚀 Missão Espacial — AC1 Flutter (3º tri)

Aplicativo **Flutter** desenvolvido como AC1 da disciplina de Flutter (3º trimestre). O app simula o planejamento financeiro e operacional de uma missão espacial em **quatro telas**, validando os dados em cada etapa até gerar o relatório final da missão.

## ✨ Funcionalidades

| Etapa | Tela / arquivo | O que faz |
| ----- | -------------- | --------- |
| 1. Configuração inicial | `Tela` — `lib/main.dart` | Informa **comandante**, **quantidade de tripulantes** e **distância do destino (anos-luz)**. Valida se os campos foram preenchidos e se os valores são maiores que zero. |
| 2. Recursos e suprimentos | `SegundaTela` — `lib/segundaTela.dart` | Informa **dias estimados de viagem** e **custo por kg de combustível**. Calcula combustível total, custo do combustível, ração de oxigênio, custo do oxigênio e orçamento total necessário. |
| 3. Gestão de risco e motores | `TerceiraTela` — `lib/terceiraTela.dart` | Informa **orçamento disponível** e **percentual de velocidade dos motores (1–100%)**. Calcula saldo final, fator de desgaste, risco de pane e alerta de falência financeira em um `AlertDialog`. |
| 4. Relatório final | `QuartaTela` — `lib/quartaTela.dart` | Exibe o resumo completo da missão (tripulação, rota, finanças, motores e status final) e permite **reiniciar a missão**. |

### Regras de cálculo

```text
combustível total   = distância × tripulantes × 1000
custo combustível   = combustível total × custo por kg
ração de oxigênio   = tripulantes × dias × 2.5
custo do oxigênio   = ração de oxigênio × 50
orçamento total     = custo combustível + custo oxigênio
saldo final         = orçamento disponível − orçamento total
fator de desgaste   = (percentual de velocidade ÷ 10) × dias
```

- **Alta probabilidade de pane:** percentual de velocidade maior que **80%**.
- **Status final:** `Missão Concluída com Sucesso` quando o saldo final é maior ou igual a zero **e** a velocidade é de até 80%; caso contrário, `Missão Resgatada com Avarias`.

## 🛠️ Tecnologias

- [Flutter](https://flutter.dev/) / [Dart](https://dart.dev/) (SDK `^3.11.5`)
- Material Design (`uses-material-design: true`)
- Sem dependências externas além do próprio Flutter
- Lints: `flutter_lints`

## 📁 Estrutura

```text
lib/
├── main.dart          # Ponto de entrada e primeira tela (tripulação e destino)
├── segundaTela.dart   # Recursos e suprimentos
├── terceiraTela.dart  # Gestão de risco e ajuste de motores
├── quartaTela.dart    # Relatório final da missão
└── widgets.dart       # Componentes reutilizáveis (texto, botão, linha, título)
android/ ios/ web/ windows/ linux/ macos/   # Projetos gerados pelo flutter create
pubspec.yaml           # Configuração do projeto e dependências
```

## ▶️ Como executar

Pré-requisitos: Flutter instalado e configurado (`flutter doctor`).

```bash
flutter pub get
flutter run
```

Para escolher um dispositivo específico:

```bash
flutter run -d chrome      # Web
flutter run -d windows     # Windows desktop
```

## 📝 Observações

- Projeto acadêmico originalmente criado com `flutter create` (pacote `flutter_application_1`).
- Artefatos de build e configurações locais de IDE (`build/`, `.dart_tool/`, `.idea/`) não são versionados.
- O código-fonte foi mantido como entregue na atividade.
