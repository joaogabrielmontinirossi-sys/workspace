# Pepsi Doidão Workspace

Todos os meus apps num lugar só: https://joaogabrielmontinirossi-sys.github.io/workspace/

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
