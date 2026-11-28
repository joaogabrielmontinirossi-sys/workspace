# Pasta "Pepsi Doidão Workspace" no Google Drive

**Opcional e desligado por padrão.** Sem ligar nada, os apps continuam como sempre: cada um guarda o seu arquivo na área privada do app no Drive e pede só a permissão `drive.appdata`.

Ligando **Pasta visível no Drive** na seção de sincronização do Workspace (vale para todos os apps daquele navegador, e precisa reconectar a conta), os apps sincronizam gravando um arquivo por app em **Meu Drive / Pepsi Doidão Workspace**:

| Arquivo | Quem grava | Para quê |
| --- | --- | --- |
| `<app>-sync.json` (ex.: `kanban-sync.json`) | o próprio app | os dados do app, do mesmo jeito da sincronização por pasta |
| `<app>-claude.json` (ex.: `kanban-claude.json`) | o Claude (ou você) | caixa de entrada: o app lê e mescla; nunca apaga |

## Seus dados antigos

Até esta mudança, os arquivos ficavam na **área privada do app** no Drive (`appDataFolder`), que só os próprios apps enxergam.

- Na primeira sincronização depois de reconectar a conta, cada app **copia** o arquivo da área privada para a pasta visível.
- O arquivo da área privada **não é apagado nem alterado** depois disso: fica como cópia de segurança.
- Se a leitura da área privada falhar, nada é criado e o app tenta de novo na próxima sincronização.
- Enquanto a conexão for a antiga (sem a permissão nova), tudo continua como antes, na área privada.
- Os anexos do Alvorada (`f-…`) continuam na área privada.

## Permissões pedidas ao Google (só com a opção ligada)

- `drive.appdata`: a área privada antiga (para migrar e para a cópia de segurança).
- `drive.file`: criar e editar só os arquivos que os próprios apps criaram (a pasta e os `-sync.json`).
- `drive.readonly`: ler a caixa de entrada `<app>-claude.json`, que é criada por outro programa. Sem ela, a sincronização funciona normalmente e só a caixa de entrada é ignorada.

Se a tela do Google avisar que o app não é verificado, é porque o cliente OAuth é seu e pessoal: deixe o app em "Teste" no Google Cloud Console com o seu e-mail como usuário de teste e continue.

## Caixa de entrada (`<app>-claude.json`)

- Mesmo formato do `<app>-sync.json` daquele app (mesmo campo `app`). Pode conter só os registros novos ou alterados.
- A mescla é a de sempre: para cada registro vale o `mod` mais alto; exclusões vão como lápide (`tomb`/`tombstones`) com horário maior que o `mod` do registro.
- Cada aparelho aplica a caixa uma vez por versão do arquivo (guarda o id e o `modifiedTime` em `localStorage`, chave `pdw-inbox-<app>-claude.json`). Para mandar mais coisas, regrave o arquivo.
- Um registro mais novo no app nunca é sobrescrito por um mais velho da caixa.

O código que faz tudo isso é o bloco `PDW`, repetido em `gsync.js`, nos `sync.js` dos apps e no `index.html` do Workspace.

## Desligar depois

Desmarque a opção no Workspace. Os apps voltam para a área privada; cada aparelho reenvia o que tem na próxima sincronização, e a pasta visível continua no Drive como estava.

## Modos (Pessoal, Trabalho, Estudo)

O Workspace tem três modos com os mesmos apps e dados separados (veja `modo.js`). Cada modo tem os seus arquivos na pasta:

| Modo | Dados | Caixa de entrada |
| --- | --- | --- |
| Pessoal (os dados que já existiam) | `kanban-sync.json` | `kanban-claude.json` |
| Trabalho | `kanban-trabalho-sync.json` | `kanban-trabalho-claude.json` |
| Estudo | `kanban-estudo-sync.json` | `kanban-estudo-claude.json` |

O `workspace-sync.json` é um só para os três modos.
