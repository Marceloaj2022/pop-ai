export interface POP {
  id: string;
  title: string;
  area: string;
  objective: string;
  materials: string[];
  steps: { title: string; description: string }[];
  risks: string[];
  responsible: string;
  version: string;
  status: 'draft' | 'published' | 'review';
  lastUpdated: string;
}

export const MOCK_POPS: POP[] = [
  {
    id: '1',
    title: 'Abertura de Caixa PDV',
    area: 'Operacional / Vendas',
    objective: 'Garantir que o ponto de venda esteja pronto para operação com fundo de troco conferido.',
    materials: ['Chave do caixa', 'Relatório de sangria anterior', 'Fundo de troco'],
    steps: [
      { title: 'Conferência de Fundo', description: 'Contar todas as cédulas e moedas do fundo de troco inicial.' },
      { title: 'Login no Sistema', description: 'Inserir credenciais no software de PDV e selecionar "Abertura".' },
      { title: 'Impressão de Comprovante', description: 'Emitir a via de abertura e assinar junto ao gerente.' }
    ],
    risks: ['Divergência de valores', 'Erro de login por senha expirada'],
    responsible: 'Operador de Caixa',
    version: '2.1',
    status: 'published',
    lastUpdated: '2024-03-20'
  },
  {
    id: '2',
    title: 'Higienização de Máquinas de Café',
    area: 'Manutenção / Copa',
    objective: 'Manter a qualidade do café e a vida útil do equipamento.',
    materials: ['Pastilha de limpeza', 'Escova de cerdas macias', 'Água filtrada'],
    steps: [
      { title: 'Esvaziamento', description: 'Retirar borra e água residual dos compartimentos.' },
      { title: 'Ciclo de Limpeza', description: 'Inserir pastilha e acionar o modo de manutenção automática.' }
    ],
    risks: ['Queimaduras por vapor', 'Contaminação por resíduo químico'],
    responsible: 'Equipe de Facilities',
    version: '1.0',
    status: 'review',
    lastUpdated: '2024-03-25'
  }
];

export const AI_SUGGESTIONS = [
  "Adicione uma etapa de conferência visual antes de fechar o compartimento.",
  "O responsável 'Gerente' parece sobrecarregado, considere delegar a conferência final.",
  "Este POP pode ser resumido em 3 áudios de 30s para o NotebookLM."
];
