import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/services/demo_mode.dart';
import '../../../aluno/domain/repositories/aluno_repository.dart';
import '../../../aluno/domain/entities/aluno_entity.dart';
import '../../../atividade/domain/entities/atividade_entity.dart';
import '../../../medicao/domain/entities/medicao_entity.dart';

class PersonalDashboardController extends ChangeNotifier {
  final AlunoRepository alunoRepository;

  List<AlunoEntity> _alunos = [];
  List<Map<String, dynamic>> _leaderboard = [];
  bool _isLoading = false;
  
  // Mapa de estado para simular carregamento de botões/ações específicas (ex: whatsapp ou cobrança)
  final Map<String, bool> _loadingStates = {};

  PersonalDashboardController({required this.alunoRepository}) {
    loadDashboardData();
  }

  bool get isLoading => _isLoading;
  Map<String, bool> get loadingStates => _loadingStates;

  List<Map<String, dynamic>> get leaderboard => _leaderboard;

  List<AlunoEntity> get aniversariantes {
    final now = DateTime.now();
    return _alunos.where((aluno) => aluno.dataNascimento.day == now.day && aluno.dataNascimento.month == now.month).toList();
  }

  double get faturamentoPrevisto => _alunos.length * 150.0;
  double get faturamentoRecebido => _alunos.where((a) => !a.mensalidadePendente).length * 150.0;
  double get taxaChurnPrevista => (_alunos.isEmpty) ? 0.0 : (alunosEmAlerta.length / _alunos.length) * 100.0;

  Future<void> loadDashboardData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final fetchedAlunos = await alunoRepository.getAllAlunos();
      final List<AlunoEntity> processedAlunos = [];

      final now = DateTime.now();

      for (var aluno in fetchedAlunos) {
        final alunoId = aluno.id;
        if (alunoId == null) {
          processedAlunos.add(aluno);
          continue;
        }

        List<AtividadeEntity> activities = [];
        List<MedicaoEntity> measurements = [];

        // 1. Busca atividades e medições (Firestore ou DemoMode)
        if (DemoMode.isDemoMode) {
          activities = DemoMode.atividades.where((a) => a.alunoId == alunoId).toList();
          measurements = DemoMode.medicoes.where((m) => m.alunoId == alunoId).toList();
        } else {
          try {
            final activitiesSnapshot = await FirebaseFirestore.instance
                .collection('atividades')
                .where('alunoId', isEqualTo: alunoId)
                .get();
            activities = activitiesSnapshot.docs
                .map((doc) => AtividadeEntity.fromMap(doc.id, doc.data()))
                .toList();

            final medicoesSnapshot = await FirebaseFirestore.instance
                .collection('medicoes')
                .where('alunoId', isEqualTo: alunoId)
                .get();
            measurements = medicoesSnapshot.docs
                .map((doc) => MedicaoEntity.fromMap(doc.id, doc.data()))
                .toList();
          } catch (e) {
            debugPrint("Erro ao buscar dados do Firestore para o aluno $alunoId: $e");
          }
        }

        // 2. Lógica de Estagnação (última atividade há mais de 7 dias)
        String currentStatus = 'normal';
        
        if (activities.isNotEmpty) {
          // Achar a data da última atividade
          DateTime latestActivityDate = activities
              .map((a) => a.dataAtividade)
              .reduce((value, element) => value.isAfter(element) ? value : element);
              
          if (now.difference(latestActivityDate).inDays > 7) {
            currentStatus = 'estagnado';
          }
        } else {
          // Se não possui atividades e a conta foi criada há mais de 7 dias
          if (now.difference(aluno.createdAt).inDays > 7) {
            currentStatus = 'estagnado';
          }
        }

        // 3. Lógica de Performance (Média BPM na última semana superior ao histórico anterior)
        if (currentStatus == 'normal' && measurements.isNotEmpty) {
          final oneWeekAgo = now.subtract(const Duration(days: 7));
          
          final lastWeekMedicoes = measurements.where((m) => m.dataMedicao.isAfter(oneWeekAgo)).toList();
          final historyMedicoes = measurements.where((m) => m.dataMedicao.isBefore(oneWeekAgo)).toList();

          if (lastWeekMedicoes.isNotEmpty && historyMedicoes.isNotEmpty) {
            final double avgLastWeek = lastWeekMedicoes.fold(0.0, (acc, m) => acc + m.batimentosPorMinuto) / lastWeekMedicoes.length;
            final double avgHistory = historyMedicoes.fold(0.0, (acc, m) => acc + m.batimentosPorMinuto) / historyMedicoes.length;

            // Se a média de BPM estiver anormalmente mais elevada que o histórico anterior (limiar de +10 BPM)
            if (avgLastWeek > avgHistory + 10) {
              currentStatus = 'queda';
            }
          }
        }

        processedAlunos.add(aluno.copyWith(alunoStatus: currentStatus));
      }

      _alunos = processedAlunos;

      // Calculando o leaderboard de assiduidade baseados nas atividades na última semana
      final List<Map<String, dynamic>> tempLeaderboard = [];
      for (var student in processedAlunos) {
        final studentId = student.id;
        if (studentId == null) continue;
        
        List<AtividadeEntity> studentActivities = [];
        if (DemoMode.isDemoMode) {
          studentActivities = DemoMode.atividades.where((a) => a.alunoId == studentId).toList();
        } else {
          try {
            final snap = await FirebaseFirestore.instance
                .collection('atividades')
                .where('alunoId', isEqualTo: studentId)
                .get();
            studentActivities = snap.docs.map((doc) => AtividadeEntity.fromMap(doc.id, doc.data())).toList();
          } catch (_) {}
        }
        
        final oneWeekAgo = now.subtract(const Duration(days: 7));
        final activeCount = studentActivities.where((a) => a.dataAtividade.isAfter(oneWeekAgo)).length;
        
        tempLeaderboard.add({
          'nome': student.nome,
          'quantidade': activeCount,
        });
      }
      tempLeaderboard.sort((a, b) => (b['quantidade'] as int).compareTo(a['quantidade'] as int));
      _leaderboard = tempLeaderboard.take(3).toList();

    } catch (e) {
      debugPrint("Erro ao carregar dados do dashboard: $e");
      _alunos = [];
      _leaderboard = [];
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

  // Dispara mensagem no WhatsApp usando o url_launcher
  Future<bool> dispararWhatsApp({required String telefone, required String mensagem}) async {
    // Sanitização simples do telefone
    String cleanPhone = telefone.replaceAll(RegExp(r'\D'), '');
    if (cleanPhone.length == 10 || cleanPhone.length == 11) {
      cleanPhone = '55$cleanPhone';
    }
    
    final String url = 'https://wa.me/$cleanPhone/?text=${Uri.encodeComponent(mensagem)}';
    final Uri uri = Uri.parse(url);
    
    try {
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
      return false;
    } catch (e) {
      debugPrint("Erro ao disparar WhatsApp: $e");
      return false;
    }
  }
}
