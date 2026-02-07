# 📸 Instagram Feed Clone - Flutter

Este projeto é uma réplica visual da interface do Feed do Instagram, desenvolvida utilizando **Flutter**. O objetivo principal foi exercitar a construção de layouts complexos, manipulação de assets e gerenciamento de estado simples.

## 📱 O Projeto

O aplicativo recria a experiência visual do Instagram com fidelidade "Pixel Perfect", utilizando a técnica de fatiamento de imagens (slicing) para compor a interface.

### Principais Funcionalidades:
* **Feed com Rolagem Vertical:** Lista infinita de postagens utilizando `ListView`.
* **Barras Fixas:** Barra superior (Stories/Logo) e Barra de navegação inferior fixas, simulando o comportamento nativo.
* **Interatividade:** Botão de "Curtir" (Like) totalmente funcional com alteração de estado (visual e lógico).
* **Layout em Camadas:** Uso avançado de `Stack` e `Positioned` para sobrepor elementos interativos (botões) sobre o layout estático.



---

## 🛠️ Tecnologias Utilizadas

* **Linguagem:** Dart
* **Framework:** Flutter
* **IDE:** VS Code

## 🧩 Estrutura e Desafios

Um dos maiores desafios deste projeto foi alinhar perfeitamente os componentes interativos com o design estático.

**Solução Técnica:**
Utilizei o widget `Stack` para criar camadas. A imagem do post serve como fundo, e o widget `IconButton` foi posicionado milimetricamente usando `Positioned` para coincidir com o ícone da imagem original, criando uma experiência de usuário fluida e invisível.

```dart
// Exemplo do trecho de código da interatividade
Stack(
  children: [
    Image.asset('assets/post.png'), // Camada Visual
    Positioned(
      bottom: 80, 
      left: 5,
      child: IconButton(
        icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border),
        color: isLiked ? Colors.red : Colors.transparent,
        onPressed: () {
          setState(() {
            isLiked = !isLiked; // Alterna o estado
          });
        },
      ),
    ),
  ],
)
