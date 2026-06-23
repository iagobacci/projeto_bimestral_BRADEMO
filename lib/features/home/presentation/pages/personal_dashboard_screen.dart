import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../controller/personal_dashboard_controller.dart';
import '../controller/home_controller.dart';
import '../widgets/dashboard_cards.dart';
import '../../../aluno/domain/entities/aluno_entity.dart';

class PersonalDashboardScreen extends StatelessWidget {
  final bool isNested;
  final Widget? drawer;
  final Widget? bottomNavigationBar;

  const PersonalDashboardScreen({
    super.key,
    this.isNested = false,
    this.drawer,
    this.bottomNavigationBar,
  });

  // Função para abrir o modal de contexto para incentivar o aluno (Quadro B)
  void _openIncentivoModal(BuildContext context, AlunoEntity aluno, PersonalDashboardController controller) {
    final String defaultMsg = aluno.alunoStatus == 'estagnado'
        ? 'Olá ${aluno.nome.split(' ').first}, notei que o teu rendimento no agachamento estagnou nos últimos 7 dias. Vamos ajustar? 💪'
        : 'Olá ${aluno.nome.split(' ').first}, notei que o teu rendimento geral teve uma queda recente. Vamos marcar de ajustar o treino? 💪';

    final messageController = TextEditingController(text: defaultMsg);

    showModalBottomSheet(
      context: context,
      backgroundColor: cardBackgroundAlt,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 24,
            left: 20,
            right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Disparar Incentivo (WhatsApp)',
                    style: TextStyle(
                      color: textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: textTertiary),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Esta mensagem será pré-preenchida no WhatsApp do aluno para incentivar o retorno aos treinos:',
                style: TextStyle(color: textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: messageController,
                maxLines: 4,
                style: const TextStyle(color: textPrimary, fontSize: 14),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: widgetsColor,
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: baseGreen),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: baseGreen,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () async {
                    Navigator.pop(context);
                    
                    final actionId = 'incentive_${aluno.id}';
                    controller.setLoadingState(actionId, true);

                    // Dispara o WhatsApp com url_launcher
                    await controller.dispararWhatsApp(
                      telefone: aluno.telefone ?? '',
                      mensagem: messageController.text,
                    );

                    controller.setLoadingState(actionId, false);

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: const [
                              Icon(Icons.check_circle, color: Colors.black),
                              SizedBox(width: 8),
                              Text('Incentivo enviado com sucesso via WhatsApp!', style: TextStyle(color: Colors.black)),
                            ],
                          ),
                          backgroundColor: baseGreen,
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    }
                  },
                  child: const Text('Enviar Mensagem'),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  // Função para abrir o modal de contexto de aniversário (Marketing de Relacionamento)
  void _openAniversarioModal(BuildContext context, AlunoEntity aluno, PersonalDashboardController controller) {
    final String defaultMsg = 'Parabéns, ${aluno.nome.split(' ').first}! Que este novo ciclo traga muita saúde, foco e treinos incríveis. Vamos com tudo! 🎂🎉';
    final messageController = TextEditingController(text: defaultMsg);

    showModalBottomSheet(
      context: context,
      backgroundColor: cardBackgroundAlt,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 24,
            left: 20,
            right: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Enviar Parabéns (WhatsApp)',
                    style: TextStyle(
                      color: textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: textTertiary),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Esta mensagem comemorativa será enviada para o WhatsApp do aluno:',
                style: TextStyle(color: textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: messageController,
                maxLines: 4,
                style: const TextStyle(color: textPrimary, fontSize: 14),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: widgetsColor,
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.white12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: baseGreen),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: baseGreen,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () async {
                    Navigator.pop(context);
                    
                    final actionId = 'birthday_${aluno.id}';
                    controller.setLoadingState(actionId, true);

                    // Dispara o WhatsApp com o parabéns
                    await controller.dispararWhatsApp(
                      telefone: aluno.telefone ?? '',
                      mensagem: messageController.text,
                    );

                    controller.setLoadingState(actionId, false);

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: const [
                              Icon(Icons.cake, color: Colors.black),
                              SizedBox(width: 8),
                              Text('Mensagem de parabéns enviada com sucesso!', style: TextStyle(color: Colors.black)),
                            ],
                          ),
                          backgroundColor: baseGreen,
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    }
                  },
                  child: const Text('Enviar Parabéns'),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  // Função para simular disparo de cobrança Pix/Mensalidade (Quadro C)
  void _dispararCobranca(BuildContext context, AlunoEntity aluno, PersonalDashboardController controller) async {
    final actionId = 'cobranca_${aluno.id}';
    controller.setLoadingState(actionId, true);

    // Simula processamento de backend (FastAPI/Python) por 1 segundo
    await Future.delayed(const Duration(seconds: 1));

    // Dispara a URL do WhatsApp com a mensagem de cobrança e chave Pix fictícia
    final String mensagem = 'Olá ${aluno.nome.split(' ').first}, lembrete de mensalidade pendente no valor de R\$ ${aluno.valorPendente.toStringAsFixed(2)}. Regularize usando a chave Pix fictícia: pix@healthpulse.com.br. Obrigado!';

    await controller.dispararWhatsApp(
      telefone: aluno.telefone ?? '',
      mensagem: mensagem,
    );

    controller.setLoadingState(actionId, false);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.payment, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                'Mensagem de cobrança (R\$ ${aluno.valorPendente.toStringAsFixed(2)}) enviada para ${aluno.nome}!',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          backgroundColor: errorColor,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Widget _buildFinancialKPIs(BuildContext context, PersonalDashboardController controller) {
    final previsto = controller.faturamentoPrevisto;
    final recebido = controller.faturamentoRecebido;
    final churn = controller.taxaChurnPrevista;
    final progress = previsto > 0 ? (recebido / previsto) : 0.0;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBackgroundAlt,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resumo Financeiro Consolidado',
            style: TextStyle(
              color: textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildKPICell('Previsto', 'R\$ ${previsto.toStringAsFixed(2)}', Colors.white70),
              _buildKPICell('Recebido', 'R\$ ${recebido.toStringAsFixed(2)}', baseGreen),
              _buildKPICell('Churn', '${churn.toStringAsFixed(0)}%', churn > 30 ? errorColor : Colors.amber),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Progresso de Recebimento',
                style: TextStyle(color: textSecondary, fontSize: 12),
              ),
              Text(
                '${(progress * 100).toStringAsFixed(0)}% pago',
                style: const TextStyle(color: baseGreen, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(baseGreen),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKPICell(String label, String value, Color valueColor) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(color: textTertiary, fontSize: 11),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAniversariantesCard(BuildContext context, PersonalDashboardController controller) {
    final aniversariantes = controller.aniversariantesDeHoje;
    if (aniversariantes.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1C24), // Subtle dark purple tint for celebration
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF5D3E82).withOpacity(0.4), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.cake_rounded, color: Colors.purpleAccent, size: 20),
              SizedBox(width: 8),
              Text(
                'Aniversariantes de Hoje! 🎉',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...aniversariantes.map((aluno) {
            final actionId = 'birthday_${aluno.id}';
            final isActionLoading = controller.loadingStates[actionId] ?? false;

            return Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: const AssetImage('assets/images/profile.png'),
                    backgroundColor: baseGreen.withOpacity(0.1),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          aluno.nome,
                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Que tal mandar um parabéns?',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: isActionLoading
                        ? null
                        : () => _openAniversarioModal(context, aluno, controller),
                    icon: isActionLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: baseGreen,
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(
                            Icons.cake_rounded,
                            color: Colors.purpleAccent,
                            size: 24,
                          ),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF2C1E3C),
                      padding: const EdgeInsets.all(10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildLeaderboardCard(BuildContext context, PersonalDashboardController controller) {
    final leaderboard = controller.rankingAssiduidade;
    if (leaderboard.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBackgroundAlt,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.emoji_events_rounded, color: Colors.amber, size: 20),
              SizedBox(width: 8),
              Text(
                'Ranking de Assiduidade (Semana)',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...leaderboard.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final rank = index + 1;
            final nome = item.nome;
            final quantidade = item.atividadesContagemSemana;

            Color rankColor;
            IconData rankIcon;
            if (rank == 1) {
              rankColor = Colors.amber;
              rankIcon = Icons.workspace_premium;
            } else if (rank == 2) {
              rankColor = const Color(0xFFC0C0C0); // Silver
              rankIcon = Icons.workspace_premium;
            } else {
              rankColor = const Color(0xFFCD7F32); // Bronze
              rankIcon = Icons.workspace_premium;
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: rankColor.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      rankIcon,
                      color: rankColor,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      nome,
                      style: const TextStyle(
                        color: textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    '$quantidade ${quantidade == 1 ? "treino" : "treinos"}',
                    style: const TextStyle(
                      color: baseGreen,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PersonalDashboardController>(
      builder: (context, controller, child) {
        if (controller.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: baseGreen),
          );
        }

        final alertas = controller.alunosEmAlerta;
        final inadimplentes = controller.alunosInadimplentes;
        final agenda = controller.agendaDeHoje;

        final contentColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isNested) ...[
              // Cabeçalho para o Personal Trainer (quando não aninhado)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Builder(
                        builder: (context) => GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openDrawer();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                              color: baseGreen,
                              shape: BoxShape.circle,
                            ),
                            child: const CircleAvatar(
                              radius: 25,
                              backgroundImage: AssetImage('assets/images/profile.png'),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Bem-Vindo de Volta!", style: TextStyle(color: Colors.white70, fontSize: 14)),
                          Consumer<HomeController>(
                            builder: (context, homeCtrl, _) {
                              return Text(
                                homeCtrl.userName,
                                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Consumer<HomeController>(
                        builder: (context, homeCtrl, _) => GestureDetector(
                          onTap: () async {
                            await homeCtrl.forceRefresh();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Dados atualizados!'),
                                  backgroundColor: Color.fromRGBO(41, 227, 60, 1),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                          child: const Icon(Icons.refresh, color: Colors.white, size: 28),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.search, color: Colors.white, size: 28),
                      const SizedBox(width: 12),
                      const Icon(Icons.notifications, color: Colors.white, size: 28),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],

            // KPIs rápidos e financeiros
            _buildFinancialKPIs(context, controller),

            // Aniversariantes do Dia
            _buildAniversariantesCard(context, controller),

            // 1. Quadro A/B - Alertas Críticos de Performance/Retenção
            const Row(
              children: [
                Icon(Icons.notifications_active, color: Colors.amber, size: 22),
                SizedBox(width: 8),
                Text(
                  'Alertas de Performance (Retenção)',
                  style: TextStyle(
                    color: textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (alertas.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Nenhum aluno em risco esta semana.',
                  style: TextStyle(color: textTertiary, fontSize: 14),
                ),
              )
            else
              ...alertas.map((aluno) {
                final actionId = 'incentive_${aluno.id}';
                final isActionLoading = controller.loadingStates[actionId] ?? false;
                return AlertaRiscoCard(
                  aluno: aluno,
                  isLoading: isActionLoading,
                  onSendIncentive: () => _openIncentivoModal(context, aluno, controller),
                );
              }),

            const SizedBox(height: 28),

            // Ranking de Assiduidade (Leaderboard)
            _buildLeaderboardCard(context, controller),

            // 2. Quadro A - Agenda do Dia
            const Row(
              children: [
                Icon(Icons.calendar_month, color: baseGreen, size: 22),
                SizedBox(width: 8),
                Text(
                  'Agenda de Hoje',
                  style: TextStyle(
                    color: textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (agenda.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Nenhum treino agendado para hoje.',
                  style: TextStyle(color: textTertiary, fontSize: 14),
                ),
              )
            else
              ...agenda.map((item) {
                return AgendaItemTile(
                  hora: item['hora'] ?? '--:--',
                  nomeAluno: item['nome'] ?? 'Sem Nome',
                );
              }),

            const SizedBox(height: 28),

            // 3. Quadro C - Painel Financeiro / Cobrança
            const Row(
              children: [
                Icon(Icons.account_balance_wallet_rounded, color: errorColor, size: 22),
                SizedBox(width: 8),
                Text(
                  'Pendências Financeiras',
                  style: TextStyle(
                    color: textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (inadimplentes.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Nenhuma mensalidade em atraso!',
                  style: TextStyle(color: textTertiary, fontSize: 14),
                ),
              )
            else
              ...inadimplentes.map((aluno) {
                final actionId = 'cobranca_${aluno.id}';
                final isActionLoading = controller.loadingStates[actionId] ?? false;
                return CobrancaCard(
                  aluno: aluno,
                  isLoading: isActionLoading,
                  onSendCobranca: () => _dispararCobranca(context, aluno, controller),
                );
              }),
            
            const SizedBox(height: 40),
          ],
        );

        if (isNested) {
          return contentColumn;
        }

        return Scaffold(
          backgroundColor: Colors.black,
          drawer: drawer,
          bottomNavigationBar: bottomNavigationBar,
          body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: contentColumn,
          ),
        );
      },
    );
  }
}
