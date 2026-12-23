# 🚗 AutoScan — Consultor Automotivo & Score de Compra/Revenda

Aplicativo desktop nativo desenvolvido em **Python (100% biblioteca padrão: `tkinter` + `sqlite3`)** para analisar veículos do mercado brasileiro, calcular o **Score de Compra e Revenda** considerando o impacto real da cor na liquidez e comparar modelos lado a lado.

![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Tkinter](https://img.shields.io/badge/GUI-Tkinter%20Nativo-0c4a6e?style=for-the-badge)
![SQLite](https://img.shields.io/badge/Database-SQLite3-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Zero Deps](https://img.shields.io/badge/Dependencies-Zero%20Externas-22c55e?style=for-the-badge)
![Tests](https://img.shields.io/badge/Tests-8%20unittest-22c55e?style=for-the-badge)

> ⚠️ *Dica: tire um print do AutoScan após clicar em **⚡ Corolla Prata**, salve em `assets/preview.png` e apague esta linha para a imagem aparecer abaixo.*

![Preview do AutoScan](assets/preview.png)

---

## 🎯 Sobre o Projeto

Na hora de comprar ou vender um carro usado, detalhes como custo de manutenção, consumo, confiabilidade e até a **cor do veículo** mudam completamente o risco e a velocidade de revenda.

O **AutoScan** reúne uma base inicial de **57 modelos populares no Brasil** e **14 cores** dentro de um banco **SQLite** local, com motor de busca tolerante a erros de digitação, cálculo ponderado de **Score de Compra e Revenda (0 a 10)**, comparador lado a lado, cadastro de novos veículos, favoritos e histórico automático — tudo sem precisar instalar nenhuma biblioteca externa para rodar.

---

## ✨ Funcionalidades

- **Consulta inteligente (`CONSULTAR`):**
  - Busca por marca, modelo e cor tolerante a acentos, apelidos (`VW`, `GM`, `Chevy`, `HR-V`) e erros de digitação (`corolaa` → `Toyota Corolla`).
  - Validação de marca + sugestões automáticas (*"Você quis dizer..."*) quando o modelo não é encontrado.
  - Botões de **Teste Rápido** em 1 clique para demonstração instantânea.
- **Motor de Score de Compra & Revenda (0 a 10):**
  - Calcula **Score de Compra** (confiabilidade, manutenção e consumo), **Score de Revenda** (liquidez do modelo + impacto real da cor escolhida) e **Nota Geral**, exibidos em cards com barras visuais e veredito prático.
- **Comparador lado a lado (`COMPARAR 2 CARROS`):**
  - Compara dois veículos (com suas respectivas cores) em 7 critérios e aponta o vencedor em cada quesito e no placar geral.
- **Catálogo SQLite & Cadastro (`CATÁLOGO / CADASTRAR`):**
  - Tabela pesquisável com todos os carros do banco (dois cliques abrem a ficha) e formulário para cadastrar novos modelos permanentemente no SQLite.
- **Histórico & Favoritos (`HISTÓRICO & FAVORITOS`):**
  - Salva automaticamente cada consulta no banco local e permite favoritar combinações modelo + cor para reabrir com dois cliques.

---

## 🧠 Decisões Técnicas

1. **Zero dependências externas em execução:** utiliza exclusivamente a biblioteca padrão do Python (`tkinter`, `sqlite3`, `difflib`, `unicodedata`, `re`, `dataclasses`, `unittest`), garantindo inicialização instantânea e portabilidade total.
2. **Busca em duas camadas (`search.py`):** normaliza o texto removendo acentos/pontuação; primeiro tenta correspondência exata priorizando o **alias mais longo** (evitando que `"Corolla"` atropele `"Corolla Cross"`); depois usa busca aproximada (`SequenceMatcher`) em janelas deslizantes de 1 a 3 palavras, ignorando aliases com menos de 4 letras (`ka`, `up`, `gol`) para evitar falsos positivos.
3. **Arquitetura modular (Separação de Responsabilidades):** dados (`seed_data.py`), persistência (`database.py`), busca (`search.py`), regra de negócio (`scoring.py`), modelos (`models.py`) e interface (`gui.py`) ficam isolados em módulos próprios — permitindo testar toda a lógica sem abrir janela gráfica.
4. **Compatibilidade com executável (`paths.py`):** detecta execução via PyInstaller (`sys.frozen`) para manter o arquivo `autoscan.db` sempre ao lado do `AutoScan.exe`.

---

## 🏗️ Estrutura do Projeto

```text
autoscan/
├── app/
│   ├── models.py          # Dataclasses de domínio (Veiculo, CorInfo, ConsultaCarro, Avaliacao)
│   ├── seed_data.py       # Base inicial de 57 modelos brasileiros e 14 cores
│   ├── database.py        # Persistência SQLite (veiculos, cores, historico, favoritos)
│   ├── search.py          # Normalização, busca exata/aproximada, validação de marca e sugestões
│   ├── scoring.py         # Cálculo de Score de Compra/Revenda e Comparador lado a lado
│   ├── paths.py           # Caminhos compatíveis com Python normal e .exe (sys.frozen)
│   └── gui.py             # Interface gráfica dark em Tkinter puro (4 abas)
├── assets/                # Prints para o README
├── docs/
│   └── DOCUMENTACAO.md    # Explicação simples de cada arquivo e bloco do código
├── tests/
│   └── test_autoscan.py   # 8 testes unitários (busca, scoring, comparador e SQLite)
├── main.py                # Ponto de entrada
├── RODAR.bat              # Abre o programa com 2 cliques no Windows
├── GERAR_EXE.bat          # Compila dist/AutoScan/AutoScan.exe via PyInstaller
└── LICENSE
```

---

## 🚀 Como Executar

### Opção 1 — Rodar direto (Python 3.10+, sem precisar de `pip install`)

```bash
git clone https://github.com/SEU-USUARIO/autoscan.git
cd autoscan
python main.py
```

*(No Windows, você também pode simplesmente dar dois cliques em **`RODAR.bat`**.)*

### Opção 2 — Gerar o executável `AutoScan.exe` no Windows

Dê dois cliques em **`GERAR_EXE.bat`** na raiz do projeto. Ele compila o aplicativo em `dist/AutoScan/AutoScan.exe` pronto para abrir sem console e para distribuir na aba **Releases** do GitHub.

---

## 🧪 Testes Automatizados

```bash
python -m unittest discover -s tests -v
```

---

## 📖 Documentação Interna

Para entender rapidamente cada arquivo e saber onde alterar regras, notas ou cores, consulte [`docs/DOCUMENTACAO.md`](docs/DOCUMENTACAO.md).

---

## 👨‍💻 Autor

Desenvolvido por **Lucas Barbosa Diniz**

[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/SEU-USUARIO)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://linkedin.com/in/SEU-LINKEDIN)
