import '../models/map_node.dart';

class LogicMapDataRebuilt {
  static MapNode getLogicMap() {
    return MapNode(
      id: 'root',
      title: 'Lógica Proposicional e Validade de Argumentos',
      children: [
        MapNode(
          id: 'fundamentos',
          title: 'Fundamentos da Lógica',
          children: [
            MapNode(id: 'negacao', title: 'Negação', lessonId: 'les_logic_negation'),
            MapNode(id: 'tabela_verdade', title: 'Tabela Verdade', lessonId: 'les_logic_truth_table'),
            MapNode(id: 'conjuncao', title: 'Conjunção (E)', lessonId: 'les_logic_conjunction'),
            MapNode(id: 'disjuncao', title: 'Disjunção (OU)', lessonId: 'les_logic_disjunction'),
            MapNode(id: 'condicional', title: 'Condicional (Se... Então)', lessonId: 'les_logic_conditional'),
            MapNode(id: 'bicondicional', title: 'Bicondicional (Se e Somente Se)', lessonId: 'les_logic_biconditional'),
            MapNode(id: 'classificacao', title: 'Classificação', children: [
              MapNode(id: 'tautologia', title: 'Tautologia', lessonId: 'les_logic_tautology'),
              MapNode(id: 'contradicao', title: 'Contradição', lessonId: 'les_logic_contradiction'),
              MapNode(id: 'contingencia', title: 'Contingência', lessonId: 'les_logic_contingency'),
            ]),
          ]
        ),
        MapNode(
          id: 'regras_inferencia',
          title: 'Regras de Inferência',
          children: [
            MapNode(id: 'mp', title: 'Modus Ponens', lessonId: 'les_logic_modus_ponens'),
            MapNode(id: 'mt', title: 'Modus Tollens', lessonId: 'les_logic_modus_tollens'),
            MapNode(id: 'sd', title: 'Silogismo Disjuntivo', lessonId: 'les_logic_silogismo_disjuntivo'),
            MapNode(id: 'sh', title: 'Silogismo Hipotético', lessonId: 'les_logic_silogismo_hipotetico'),
          ]
        ),
      ]
    );
  }
}
