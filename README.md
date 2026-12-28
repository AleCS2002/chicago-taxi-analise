# Táxis em Chicago: a chuva deixa as corridas mais longas?

Análise de corridas de táxi em Chicago: empresas com mais viagens, bairros de destino mais frequentes e efeito do clima na duração das viagens entre o Loop e o Aeroporto O'Hare. Projeto do bootcamp de Análise de Dados da TripleTen.

## Principais resultados

- Aos sábados com clima ruim, a corrida Loop–O'Hare durou em média **40,5 min**, contra **33,3 min** com clima bom (cerca de 21% a mais).
- **Flash Cab** lidera com 19.558 corridas em 15 e 16 de novembro de 2017.
- **Loop** e **River North** são os principais destinos.

## Coleta e consultas
- `coleta_clima.py`: coleta dos dados de clima em uma página da web, com BeautifulSoup.
- `consultas.sql`: consultas com `JOIN`, `CASE` e agregações.

## Dados

| Arquivo | Conteúdo |
|---|---|
| `project_sql_result_01.csv` | Número de corridas por empresa (15 e 16/11/2017) |
| `project_sql_result_04.csv` | Média de viagens encerradas por bairro (novembro/2017) |
| `project_sql_result_07.csv` | Corridas Loop–O'Hare aos sábados: data e hora, clima e duração |

## Metodologia

1. **Verificação:** tipos de dados e duplicatas.
2. **Análise exploratória:** top 10 empresas e top 10 bairros de destino.
3. **Teste de hipóteses:** teste t de Welch (α = 0,05).
   - H0: a duração média das corridas é igual nos sábados com clima bom e ruim.
   - H1: a duração média é diferente.

## Resultados

![Top 10 empresas e bairros](images/top_empresas_bairros.png)

| Clima (sábados) | Corridas | Duração média | Mediana |
|---|---|---|---|
| Bom | 888 | 33,3 min | 30,0 min |
| Ruim | 180 | 40,5 min | 42,3 min |

Valor p < 0,001: rejeitamos H0.

## Conclusão

Há evidência de que a duração média das corridas entre o Loop e o O'Hare muda nos sábados com clima ruim, quando elas são mais longas. A demanda se concentra em poucas empresas e bairros centrais.

## Limitações

- O estudo cobre apenas novembro de 2017 e um único trajeto no teste.
- O resultado mostra uma associação: outros fatores, como o trânsito por horário, não foram controlados.
- "Clima ruim" é uma categoria dos dados e pode incluir mais do que chuva.

## Próximos passos

Ampliar o período para vários meses e comparar corridas do mesmo horário, para separar o efeito do clima do efeito do trânsito.

## Tecnologias

Python · Pandas · SciPy · Seaborn · Matplotlib · Jupyter Notebook

## Como executar

```bash
pip install -r requirements.txt
jupyter notebook analise_taxis_chicago.ipynb
```

Execute os comandos na pasta raiz do repositório, onde também devem ficar os arquivos `project_sql_result_*.csv`.

## Autor

**Alexandre de Carvalho Silva** · [GitHub](https://github.com/AleCS2002)
