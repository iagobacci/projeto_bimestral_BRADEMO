import 'package:flutter/material.dart';
import '../../../../core/services/demo_mode.dart';
import '../../../aluno/domain/repositories/aluno_repository.dart';
import '../../../aluno/domain/entities/aluno_entity.dart';

class PersonalDashboardController extends ChangeNotifier {
  final AlunoRepository alunoRepository;

  List<AlunoEntity> _alunos = [];
  bool _isLoading = false;
  
  // Mapa de estado para simular carregamento de botões/ações específicas (ex: whatsapp ou cobrança)
  final Map<String, bool> _loadingStates = {};

  PersonalDashboardController({required this.alunoRepository}) {
    loadDashboardData();
  }

  bool get isLoading => _isLoading;
  Map<String, bool> get loadingStates => _loadingStates;

  Future<void> loadDashboardData() async {
    _isLoading = true;
    notifyListeners();

    try {
      _alunos = await alunoRepository.getAllAlunos();
    } catch (e) {
      _alunos = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  // Alunos com status 'estagnado' ou 'queda'
  List<AlunoEntity> get alunosEmAlerta {
    return _alunos.where((a) => a.alunoStatus == 'estagnado' || a.alunoStatus == 'queda').toList();
  }

  // Alunos com pendências financeiras
  List<AlunoEntity> get alunosInadimplentes {
    return _alunos.where((a) => a.mensalidadePendente).toList();
  }

  // Lista fixa simulando a agenda do dia
  List<Map<String, String>> get agendaDeHoje {
    return const [
      {'hora': '08:00', 'nome': 'Jonas Ribeiro da Rosa'},
      {'hora': '10:00', 'nome': 'Maria Souza'},
    ];
  }

  // Atualiza o estado de carregamento de uma ação e notifica a UI
  void setLoadingState(String actionId, bool isLoading) {
    _loadingStates[actionId] = isLoading;
    notifyListeners();
  }
}
