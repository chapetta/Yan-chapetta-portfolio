# Yan Chapetta · Dados e BI

[Visitar o portfólio](https://yan-chapetta-portfolio.vercel.app/) · [Estudo de mobilidade](https://github.com/chapetta/rentabilidade-uber-99) · [Currículo público](public/Yan_Chapetta_Dados_BI.pdf)

O destaque é uma pergunta que surgiu no meu trabalho como motorista. O turno com mais corridas também rende mais por hora? O leitor pode alternar entre dois recortes, abrir o método e conferir o resultado em SQL. Os estudos de MySQL e Python aparecem a seguir. O desenvolvimento web integra a seção de formação.

![Capa do portfólio de Yan Chapetta](public/preview-dados.png)

## Como executar

Use Node.js compatível com Vite 7 e o arquivo de dependências do projeto. Rode `npm ci` e depois `npm run dev`. Para conferir a versão de produção, use `npm run build` e `npm run preview`.

## Onde atualizar

- [Página inicial](index.html) com conteúdo em HTML para leitura mesmo antes do carregamento do JavaScript.
- [Estilos responsivos](src/portfolio.css) e [comparação de turnos](src/turnos.js). O gráfico inicial e a tabela com os dois turnos estão no HTML.
- [Consulta de conferência](public/comparar_turnos.sql) e [relatório de uma página](public/Receita_por_hora.pdf). As cópias deste repositório e do estudo de mobilidade correspondem ao mesmo recorte.
- [Currículo](public/Yan_Chapetta_Dados_BI.pdf), [imagem de compartilhamento](public/preview-dados.png) e [manifesto](public/manifest.json).

A página atual usa HTML, CSS e JavaScript com Vite. Os componentes React da versão anterior continuam no repositório como referência. Para atualizar os números, confira o SQL, revise os dois recortes do gráfico, a tabela, os textos e os PDFs. Mantenha os registros individuais fora dos arquivos públicos.
