import '../../features/authentication/domain/entities/user_entity.dart';
import '../../features/aluno/domain/entities/aluno_entity.dart';
import '../../features/aluno/domain/repositories/aluno_repository.dart';
import '../../features/aluno/data/datasources/aluno_firebase_datasource.dart';
import '../../features/atividade/domain/entities/atividade_entity.dart';
import '../../features/atividade/domain/repositories/atividade_repository.dart';
import '../../features/medicao/domain/entities/medicao_entity.dart';
import '../../features/medicao/domain/repositories/medicao_repository.dart';
import '../../features/form_screen/data/repositories/auth_repository_impl.dart';
import '../../features/authentication/data/datasources/auth_firebase_datasource.dart';
import 'demo_mode.dart';

class MockAuthRepository implements AuthRepositoryImpl {
  @override
  AuthFirebaseDataSource get dataSource => throw UnimplementedError();

  @override
  Future<void> registerNewUser({
    required String email, 
    required String nome,
    required String senha,
    required String? genero, 
    required bool lembrarSenha,
    required bool notificacoes,
    required String tipoUsuario,
  }) async {
    DemoMode.currentUser = UserEntity(
      uid: 'mock_user_id',
      nome: nome,
      email: email,
      genero: genero,
      profilePhotoUrl: null,
      tipoUsuario: tipoUsuario,
    );
    
    if (tipoUsuario == 'aluno') {
      final exists = DemoMode.alunos.any((a) => a.email == email);
      if (!exists) {
        DemoMode.alunos.add(AlunoEntity(
          id: 'mock_user_id',
          nome: nome,
          email: email,
          dataNascimento: DateTime.now().subtract(const Duration(days: 365 * 20)),
          genero: genero,
          userId: 'mock_user_id',
          createdAt: DateTime.now(),
        ));
      }
    }
  }

  @override
  Future<UserEntity> signIn(String email, String password) async {
    final tipo = email.contains('personal') ? 'personal' : 'aluno';
    final nome = email.contains('personal') ? 'Personal Demo' : 'João Silva (Demo)';
    DemoMode.currentUser = UserEntity(
      uid: tipo == 'personal' ? 'mock_personal_id' : 'mock_aluno_id',
      nome: nome,
      email: email,
      genero: 'Masculino',
      profilePhotoUrl: null,
      tipoUsuario: tipo,
    );
    return DemoMode.currentUser;
  }
}

class MockAlunoRepository implements AlunoRepository {
  @override
  Future<String> createAluno(AlunoEntity aluno) async {
    final id = 'aluno_${DateTime.now().millisecondsSinceEpoch}';
    final newAluno = aluno.copyWith(id: id);
    DemoMode.alunos.add(newAluno);
    return id;
  }

  @override
  Future<AlunoEntity> getAlunoById(String id) async {
    return DemoMode.alunos.firstWhere((a) => a.id == id, orElse: () => DemoMode.alunos.first);
  }

  @override
  Future<List<AlunoEntity>> getAllAlunos() async {
    return List.from(DemoMode.alunos);
  }

  @override
  Future<void> updateAluno(String id, AlunoEntity aluno) async {
    final index = DemoMode.alunos.indexWhere((a) => a.id == id);
    if (index != -1) {
      DemoMode.alunos[index] = aluno.copyWith(id: id);
    }
  }

  @override
  Future<void> deleteAluno(String id) async {
    DemoMode.alunos.removeWhere((a) => a.id == id);
  }
}

class MockAtividadeRepository implements AtividadeRepository {
  @override
  Future<String> createAtividade(AtividadeEntity atividade) async {
    final id = 'act_${DateTime.now().millisecondsSinceEpoch}';
    final newAct = atividade.copyWith(id: id);
    DemoMode.atividades.add(newAct);
    return id;
  }

  @override
  Future<AtividadeEntity> getAtividadeById(String id) async {
    return DemoMode.atividades.firstWhere((a) => a.id == id);
  }

  @override
  Future<List<AtividadeEntity>> getAllAtividades() async {
    return List.from(DemoMode.atividades);
  }

  @override
  Future<List<AtividadeEntity>> getAtividadesByAlunoId(String alunoId) async {
    return DemoMode.atividades.where((a) => a.alunoId == alunoId).toList();
  }

  @override
  Future<void> updateAtividade(String id, AtividadeEntity atividade) async {
    final index = DemoMode.atividades.indexWhere((a) => a.id == id);
    if (index != -1) {
      DemoMode.atividades[index] = atividade.copyWith(id: id);
    }
  }

  @override
  Future<void> deleteAtividade(String id) async {
    DemoMode.atividades.removeWhere((a) => a.id == id);
  }
}

class MockMedicaoRepository implements MedicaoRepository {
  @override
  Future<String> createMedicao(MedicaoEntity medicao) async {
    final id = 'med_${DateTime.now().millisecondsSinceEpoch}';
    final newMed = medicao.copyWith(id: id);
    DemoMode.medicoes.add(newMed);
    return id;
  }

  @override
  Future<MedicaoEntity> getMedicaoById(String id) async {
    return DemoMode.medicoes.firstWhere((m) => m.id == id);
  }

  @override
  Future<List<MedicaoEntity>> getAllMedicoes() async {
    return List.from(DemoMode.medicoes);
  }

  @override
  Future<List<MedicaoEntity>> getMedicoesByAlunoId(String alunoId) async {
    return DemoMode.medicoes.where((m) => m.alunoId == alunoId).toList();
  }

  @override
  Future<void> updateMedicao(String id, MedicaoEntity medicao) async {
    final index = DemoMode.medicoes.indexWhere((m) => m.id == id);
    if (index != -1) {
      DemoMode.medicoes[index] = medicao.copyWith(id: id);
    }
  }

  @override
  Future<void> deleteMedicao(String id) async {
    DemoMode.medicoes.removeWhere((m) => m.id == id);
  }
}
