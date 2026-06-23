import 'package:flutter/foundation.dart';
import '../../features/aluno/domain/entities/aluno_entity.dart';
import '../../features/atividade/domain/entities/atividade_entity.dart';
import '../../features/medicao/domain/entities/medicao_entity.dart';
import '../../features/authentication/domain/entities/user_entity.dart';

class DemoMode {
  static bool isDemoMode = kIsWeb; // Ativo por padrão na Web (Chrome)

  // Usuário atual logado (simulado)
  static UserEntity currentUser = UserEntity(
    uid: 'mock_aluno_id',
    nome: 'Jonas Ribeiro da Rosa',
    email: 'jonas.ribeiro@demo.com',
    genero: 'Masculino',
    profilePhotoUrl: null,
    tipoUsuario: 'aluno', // Pode ser 'aluno' ou 'personal'
  );

  // Listas em memória para simulação
  static final List<AlunoEntity> alunos = [
    AlunoEntity(
      id: 'mock_aluno_id',
      nome: 'Jonas Ribeiro da Rosa',
      email: 'jonas.ribeiro@demo.com',
      telefone: '(11) 99999-9999',
      dataNascimento: DateTime(DateTime.now().year - 21, 6, 24), // 21 anos (Amanhã)
      genero: 'Masculino',
      peso: 76.5,
      altura: 1.78,
      personalId: 'mock_personal_id',
      userId: 'mock_aluno_id',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
      alunoStatus: 'estagnado',
      mensalidadePendente: false,
      valorPendente: 0.0,
      atividadesContagemSemana: 1,
    ),
    AlunoEntity(
      id: 'mock_aluno_2',
      nome: 'Maria Souza',
      email: 'maria.souza@demo.com',
      telefone: '(11) 98888-8888',
      dataNascimento: DateTime(DateTime.now().year - 24, 6, 23), // 24 anos (Hoje!)
      genero: 'Feminino',
      peso: 60.2,
      altura: 1.65,
      personalId: 'mock_personal_id',
      userId: 'mock_aluno_2',
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
      alunoStatus: 'normal',
      mensalidadePendente: true,
      valorPendente: 150.0,
      atividadesContagemSemana: 4,
    ),
    AlunoEntity(
      id: 'mock_aluno_3',
      nome: 'Carlos Eduardo',
      email: 'carlos.eduardo@demo.com',
      telefone: '(11) 97777-7777',
      dataNascimento: DateTime(DateTime.now().year - 28, 9, 10),
      genero: 'Masculino',
      peso: 82.0,
      altura: 1.80,
      personalId: 'mock_personal_id',
      userId: 'mock_aluno_3',
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
      alunoStatus: 'normal',
      mensalidadePendente: false,
      valorPendente: 0.0,
      atividadesContagemSemana: 2,
    ),
  ];

  static final List<AtividadeEntity> atividades = [
    // Atividades antigas de Jonas (para marcar como estagnado)
    AtividadeEntity(
      id: 'act_1',
      alunoId: 'mock_aluno_id',
      tipo: 'Corrida',
      descricao: 'Corrida matinal leve',
      dataAtividade: DateTime.now().subtract(const Duration(days: 9)),
      duracaoMinutos: 35.0,
      distanciaMetros: 5200.0,
      calorias: 320,
      passos: 6200,
      createdAt: DateTime.now().subtract(const Duration(days: 9)),
    ),
    AtividadeEntity(
      id: 'act_2',
      alunoId: 'mock_aluno_id',
      tipo: 'Caminhada',
      descricao: 'Caminhada no parque',
      dataAtividade: DateTime.now().subtract(const Duration(days: 10)),
      duracaoMinutos: 50.0,
      distanciaMetros: 4100.0,
      calorias: 210,
      passos: 5100,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    AtividadeEntity(
      id: 'act_3',
      alunoId: 'mock_aluno_id',
      tipo: 'Ciclismo',
      descricao: 'Treino de bike',
      dataAtividade: DateTime.now().subtract(const Duration(days: 12)),
      duracaoMinutos: 45.0,
      distanciaMetros: 12000.0,
      calorias: 450,
      passos: 0,
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
    // Atividade recente de Maria (para não ser estagnada, mas testar performance)
    AtividadeEntity(
      id: 'act_4',
      alunoId: 'mock_aluno_2',
      tipo: 'Funcional',
      descricao: 'Treino funcional de perna',
      dataAtividade: DateTime.now().subtract(const Duration(days: 2)),
      duracaoMinutos: 40.0,
      distanciaMetros: 0.0,
      calorias: 280,
      passos: 0,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  static final List<MedicaoEntity> medicoes = [
    // Medições antigas de Jonas
    MedicaoEntity(
      id: 'med_1',
      alunoId: 'mock_aluno_id',
      batimentosPorMinuto: 74,
      pressaoSistolica: 120.0,
      pressaoDiastolica: 80.0,
      temperatura: 36.4,
      latitude: -23.55052,
      longitude: -46.633308,
      observacoes: 'Sensação de bem-estar.',
      dataMedicao: DateTime.now().subtract(const Duration(days: 9)),
      createdAt: DateTime.now().subtract(const Duration(days: 9)),
    ),
    MedicaoEntity(
      id: 'med_2',
      alunoId: 'mock_aluno_id',
      batimentosPorMinuto: 88,
      pressaoSistolica: 122.0,
      pressaoDiastolica: 82.0,
      temperatura: 36.6,
      latitude: -23.55052,
      longitude: -46.633308,
      observacoes: 'Medição pós-caminhada.',
      dataMedicao: DateTime.now().subtract(const Duration(days: 10)),
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    // Medições de Maria (recentes normais para não disparar alerta de Queda)
    MedicaoEntity(
      id: 'med_4',
      alunoId: 'mock_aluno_2',
      batimentosPorMinuto: 74, // Normalizado
      pressaoSistolica: 121.0,
      pressaoDiastolica: 81.0,
      temperatura: 36.5,
      dataMedicao: DateTime.now().subtract(const Duration(days: 1)),
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    MedicaoEntity(
      id: 'med_5',
      alunoId: 'mock_aluno_2',
      batimentosPorMinuto: 73, // Normalizado
      pressaoSistolica: 119.0,
      pressaoDiastolica: 79.0,
      temperatura: 36.4,
      dataMedicao: DateTime.now().subtract(const Duration(days: 2)),
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    MedicaoEntity(
      id: 'med_6',
      alunoId: 'mock_aluno_2',
      batimentosPorMinuto: 72, // Histórico antigo: ~73.5 BPM
      pressaoSistolica: 120.0,
      pressaoDiastolica: 80.0,
      temperatura: 36.2,
      dataMedicao: DateTime.now().subtract(const Duration(days: 9)),
      createdAt: DateTime.now().subtract(const Duration(days: 9)),
    ),
    MedicaoEntity(
      id: 'med_7',
      alunoId: 'mock_aluno_2',
      batimentosPorMinuto: 75,
      pressaoSistolica: 122.0,
      pressaoDiastolica: 82.0,
      temperatura: 36.3,
      dataMedicao: DateTime.now().subtract(const Duration(days: 10)),
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];
}
