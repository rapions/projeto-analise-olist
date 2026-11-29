# Análise de E-commerce Brasileiro (Olist)

Análise exploratória de ~100 mil pedidos de um marketplace brasileiro, com foco em **atraso de entrega e satisfação do cliente**.

## Problema de negócio

Quais fatores influenciam o atraso de entrega e a satisfação do cliente em um marketplace?

## Dados

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle): pedidos de 2016 a 2018, em 9 tabelas (pedidos, clientes, itens, pagamentos, avaliações, produtos, vendedores, geolocalização e tradução de categorias).

Os arquivos CSV não estão no repositório. Para reproduzir, baixe-os no Kaggle e coloque em `data/raw/`.

## O que foi feito

1. **Qualidade de dados:** auditoria de nulos, duplicatas e inconsistências em 9 tabelas.
2. **Limpeza e modelagem:** tabela única com uma linha por pedido (joins entre 8 tabelas, com validação de unicidade).
3. **KPIs e análise exploratória:** receita, ticket médio, prazo, atraso e satisfação, com 6 visualizações.
4. **SQL (SQLite):** 3 consultas de negócio em `sql/`.

## Qualidade de dados: principais achados

- Geolocalização com cerca de 261 mil linhas duplicadas (vários pontos por CEP).
- 814 pedidos com mais de uma avaliação (reduzidos a uma por pedido).
- 8 pedidos "delivered" sem data de entrega.
- Cerca de 610 produtos sem categoria (tratados como `unknown`).

## Principais resultados

- **Atraso:** 6,8% dos pedidos entregues chegam depois do prazo, mas o problema é desigual: Alagoas tem 21,4% de atraso, contra 4,5% em São Paulo. Os 5 piores estados são todos do Nordeste.
- **Satisfação:** a nota média cai de 4,17 (no prazo) para 2,72 (atraso de 1 a 7 dias) e 1,70 (atraso de mais de 7 dias).
- **Frete:** a proporção frete/preço é praticamente igual em pedidos atrasados e no prazo (medianas de 0,23 e 0,22), então o frete não explica o atraso.
- **Vendedores:** os 10 vendedores com mais atraso respondem por uma pequena parte dos atrasos. O problema está espalhado, não concentrado.
- **Receita:** crescimento contínuo em 2017, com pico em novembro de 2017 (Black Friday). São Paulo concentra a maior receita (cerca de 5,8 milhões de reais).
- **Retenção:** só 3,12% dos clientes compraram mais de uma vez.

## Recomendações

1. Revisar prazos prometidos e transportadoras no Nordeste, onde estão os maiores atrasos.
2. Priorizar a redução de atrasos graves (mais de 7 dias), que derrubam a nota para 1,70.
3. Avisar o cliente de forma proativa quando um atraso for inevitável.
4. Criar ações de retenção (como cupom na segunda compra) e medir o efeito.
5. Planejar estoque e logística para a Black Friday.

## Limitações

- Cada pedido foi associado à categoria e ao vendedor do primeiro item.
- O atraso pode ser da transportadora, e não do vendedor.
- Em Python, atraso = entrega pelo menos 1 dia depois do prazo. Em SQL, qualquer entrega depois da data estimada conta, por isso as taxas diferem (6,8% e 8,0%).

## Visualizações

![Receita mensal](images/01_receita_mensal.png)
![Top categorias](images/02_top_categorias.png)
![Atraso por estado](images/03_atraso_por_estado.png)
![Nota por faixa de atraso](images/04_nota_vs_atraso.png)
![Notas e frete](images/05_notas_e_frete.png)
![Meios de pagamento](images/06_pagamentos.png)

## Estrutura do projeto

    projeto-analise-olist/
    ├── README.md
    ├── requirements.txt
    ├── notebooks/01_eda_analise.ipynb
    ├── sql/
    ├── images/
    └── data/        (não versionada)

## Como reproduzir

    pip install -r requirements.txt
    jupyter notebook notebooks/01_eda_analise.ipynb

## Tecnologias

Python, Pandas, Matplotlib, Seaborn, SQL (SQLite), Jupyter.

## Autor

Raphael Rocha Lima | [LinkedIn](https://www.linkedin.com/in/rapions) | [GitHub](https://github.com/rapions)
