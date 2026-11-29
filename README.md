<p align="center"><a href="https://joaogabrielmontinirossi-sys.github.io/workspace/"><img src="docs/logo.jpg" width="160" alt="Logo do Pepsi Doidão"></a></p>

<h1 align="center">Pepsi Doidão Workspace</h1>

Todos os meus apps num lugar só: https://joaogabrielmontinirossi-sys.github.io/workspace/

<p align="center"><a href="https://joaogabrielmontinirossi-sys.github.io/workspace/"><img src="docs/prints/workspace.png" alt="Print do Pepsi Doidão Workspace"></a></p>
<p align="center"><img src="docs/prints/workspace-trabalho.png" width="49%" alt="Workspace no modo Trabalho"> <img src="docs/prints/workspace-apps.png" width="49%" alt="Lista de apps do Workspace"></p>

- **Lista automática.** Todo repositório desta conta com site publicado (GitHub Pages) vira uma ficha. A lista vem direto da API do GitHub a cada visita.
- **Apps abrem aqui dentro.** Cada app abre numa aba do próprio Workspace; dá para deixar vários abertos e alternar. Ctrl+clique ou “Outra aba” abre fora.
- **Uma conta Google para todos.** Conectando a conta Google no Workspace, a mesma conexão é entregue a todos os apps, que passam a sincronizar com o Drive sem configurar um por um. O Alvorada recebe o ID do cliente pronto e conecta dentro dele, porque também pede a Agenda.
- **Busca dentro dos apps.** A busca do Workspace também acha notas, tarefas, cartões, eventos e outros itens guardados pelos apps neste aparelho.
- **Vínculos.** Qualquer item pode ser ligado a itens de outros apps; os vínculos ficam no Workspace e sincronizam junto com os favoritos.
- **Enviar cópia.** Um item pode virar tarefa ou evento no Frondosa, tarefa ou página do diário no Alvorada, nota ou tarefa no Capynote, ou cartão no Kanban. A cópia leva a origem no texto e já nasce vinculada.
- **Pasta visível no Drive (opcional, desligada por padrão).** Ligada, os apps sincronizam pela pasta “Pepsi Doidão Workspace” do Google Drive, e cada um tem uma caixa de entrada (`<app>-claude.json`) para o Claude mandar itens. Os dados antigos são copiados da área privada, que fica de backup. Detalhes em [DRIVE.md](DRIVE.md).
- **Modos Pessoal, Trabalho e Estudo.** No alto da página. Os mesmos apps, com tarefas, notas e cartões separados em cada modo, como três contas. O Pessoal guarda os dados que já existiam. Cada modo sincroniza o seu próprio arquivo no Drive.
- **Favoritos sincronizados.** Favoritos e histórico de uso do Workspace vão para o arquivo `workspace-sync.json` na área privada do app no Google Drive (ou na pasta visível, se ligada).

Órbita, Capynote, Prisma, Lousa, Folhear e Ishikawa usam o módulo `gsync.js` (guardado aqui e copiado em cada app) para sincronizar pela conta Google no site e no celular. No programa de Windows eles continuam sincronizando pela pasta do Google Drive, que é uma cópia separada.

É um único arquivo, `index.html`, sem etapa de build.

## Programa para Windows

Baixe o **Workspace.exe** em [Releases](https://github.com/joaogabrielmontinirossi-sys/workspace/releases/latest) e abra com dois cliques. Não precisa instalar. Se o Windows mostrar o aviso do SmartScreen, clique em *Mais informações › Executar assim mesmo*.

Ele abre o Workspace numa janela própria do Edge (ou do Chrome), sem barra de endereço e com a logo como ícone. A janela tem os seus próprios dados, separados do navegador: na primeira vez, conecte a conta Google em **Sincronização** para trazer tudo. Depois da primeira abertura, funciona sem internet. Para abrir direto num app: `Workspace.exe #kanban`.

O `.exe` é compilado sozinho no GitHub Actions ([windows.yml](.github/workflows/windows.yml)) a cada mudança em `desktop/`. Para compilar no seu Windows: `powershell -ExecutionPolicy Bypass -File .\build.ps1` (gera `dist\Workspace.exe`).

## Como pegar o ID do cliente OAuth do Google

Para sincronizar pela conta Google, o Google exige um **ID do cliente OAuth**. É de graça, você cria uma vez só, e o mesmo ID serve para o Workspace e para todos os apps.

1. **Crie um projeto.** Abra [console.cloud.google.com/projectcreate](https://console.cloud.google.com/projectcreate), dê um nome (por exemplo, "Meus apps") e clique em **Criar**. Confira, no topo da página, se o projeto novo está selecionado.
2. **Ative as APIs.** Vá em **APIs e serviços › Biblioteca**, procure **Google Drive API** e clique em **Ativar**. Se for usar o Alvorada com a Agenda, ative também a **Google Calendar API**.
3. **Configure a tela de permissão.** Em **APIs e serviços › Tela de permissão OAuth** (ou **Google Auth Platform**), escolha o tipo **Externo**, preencha o nome do app e o seu e-mail e salve. Em **Público-alvo › Usuários de teste**, clique em **Add users** e adicione o seu próprio e-mail. Deixe o app em **Teste**: assim não precisa de verificação do Google.
4. **Crie o ID.** Em **APIs e serviços › Credenciais**, clique em **Criar credenciais › ID do cliente OAuth**:
   - Tipo de aplicativo: **Aplicativo da Web**.
   - Em **Origens JavaScript autorizadas**, clique em **Adicionar URI** e coloque exatamente `https://joaogabrielmontinirossi-sys.github.io` (sem barra e sem nada depois).
   - Se usar os programas de Windows (`.exe`), adicione também as origens deles: `http://localhost:47897` (Kanban), `http://localhost:47893` (Blocos), `http://localhost:47894` (Blocos 2), `http://localhost:47895` (Blocos 3), `http://localhost:47896` (Blocos Sem Fim), `http://localhost:47877` (Frondosa) e `http://localhost:47841` (Alvorada).
   - Deixe **URIs de redirecionamento** em branco e clique em **Criar**.
5. **Copie o ID.** Aparece uma janela com o **ID do cliente**, algo como `123456789012-abc123def456.apps.googleusercontent.com`. Copie só ele; a "chave secreta" não é usada.
6. **Cole no Workspace.** Abra o Workspace, clique em **Sincronização**, cole o ID no campo **ID do cliente OAuth do Google** e clique em **Conectar e sincronizar tudo**. Na janela do Google, escolha a sua conta e permita o acesso.

Dicas:

- **"Google hasn't verified this app" / "O Google não verificou este app":** é normal, porque o app é seu. Clique em **Avançado › Acessar (nome do app)**.
- **Erro `origin_mismatch` ou "Não é possível fazer login":** a origem do passo 4 está diferente. Ela tem que ser exatamente `https://joaogabrielmontinirossi-sys.github.io`, sem `/workspace` no fim. Mudanças no Google podem levar alguns minutos para valer.
- **Erro `access_denied`:** o seu e-mail não está em **Usuários de teste** (passo 3).
- **Em outro aparelho:** não precisa criar outro ID. Basta colar o mesmo ID no Workspace de lá.
- **Pasta visível no Drive (para o Claude):** a opção usa a permissão de ver arquivos do Drive. Com o app em **Teste**, ela funciona sem verificação.

## Os apps

<table>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/kanban/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/kanban/main/docs/captura.png" alt="Print do Kanban"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/kanban/">Kanban</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/kanban">código</a><br><sub>Quadros, listas e cartões com 120 power-ups.</sub></td><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/alvorada.jgmrossi/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/alvorada.jgmrossi/main/docs/captura.png" alt="Print do Alvorada"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/alvorada.jgmrossi/">Alvorada</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/alvorada.jgmrossi">código</a><br><sub>Calendário, tarefas, lembretes e diário, com Google Agenda.</sub></td></tr>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/orbita/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/orbita/main/screenshots/circulos.png" alt="Print do Órbita"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/orbita/">Órbita</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/orbita">código</a><br><sub>Tarefas e rotinas em círculos: o centro é o agora.</sub></td><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/frondosa/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/frondosa/main/docs/captura.png" alt="Print do Frondosa"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/frondosa/">Frondosa</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/frondosa">código</a><br><sub>Tarefas em galhos, metas na copa e o calendário no oco da coruja.</sub></td></tr>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/capynote/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/capynote/main/docs/captura.png" alt="Print do Capynote"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/capynote/">Capynote</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/capynote">código</a><br><sub>Notas, cadernos e tarefas com a calma de uma capivara.</sub></td><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/folhear/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/folhear/main/docs/captura.png" alt="Print do Folhear"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/folhear/">Folhear</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/folhear">código</a><br><sub>Simulador de livro: PDF, slides e e-books em capa dura.</sub></td></tr>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/prisma/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/prisma/main/docs/captura.png" alt="Print do Prisma"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/prisma/">Prisma</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/prisma">código</a><br><sub>Planilha vira resumo, gráficos, relatório e infográfico.</sub></td><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/ishikawa/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/ishikawa/main/docs/captura.png" alt="Print do Ishikawa"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/ishikawa/">Ishikawa</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/ishikawa">código</a><br><sub>Diagramas de causa e efeito com plano de ação.</sub></td></tr>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/lousa/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/lousa/main/docs/captura.png" alt="Print do Lousa"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/lousa/">Lousa</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/lousa">código</a><br><sub>A tela da sala de aula: 78 widgets para projetar.</sub></td><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/blocos/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/blocos/main/docs/captura.png" alt="Print do Blocos"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/blocos/">Blocos</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/blocos">código</a><br><sub>Tarefas como peças de montar.</sub></td></tr>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/blocos2/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/blocos2/main/docs/captura.png" alt="Print do Blocos 2"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/blocos2/">Blocos 2</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/blocos2">código</a><br><sub>Tarefas, notas e quadros como peças de montar.</sub></td><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/blocos3/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/blocos3/main/docs/captura.png" alt="Print do Blocos 3"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/blocos3/">Blocos 3</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/blocos3">código</a><br><sub>Simulador de montar em que cada peça é uma tarefa.</sub></td></tr>
<tr><td width="50%" valign="top"><a href="https://joaogabrielmontinirossi-sys.github.io/blocos-sem-fim/"><img src="https://raw.githubusercontent.com/joaogabrielmontinirossi-sys/blocos-sem-fim/main/docs/captura.png" alt="Print do Blocos Sem Fim"></a><br><b><a href="https://joaogabrielmontinirossi-sys.github.io/blocos-sem-fim/">Blocos Sem Fim</a></b> · <a href="https://github.com/joaogabrielmontinirossi-sys/blocos-sem-fim">código</a><br><sub>Simulador 3D de blocos de montar, por lazer.</sub></td></tr>
</table>

Os prints do Workspace são tirados sozinhos no GitHub Actions ([prints.yml](.github/workflows/prints.yml)), uma vez por mês e a cada mudança, sem conta Google e sem dados pessoais.
