import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../controller/personal_dashboard_controller.dart';
import '../controller/home_controller.dart';
import '../widgets/dashboard_cards.dart';
import '../widgets/dashboard_extensions_cards.dart';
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
    final String defaultMsg = 'Parabéns, ${aluno.nome.split(' ').first}! Desejo um ano cheio de saúde e treinos intensos! Bora comemorar na academia? 🎂🎉';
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
            FinancialKpiCard(
              previsto: controller.faturamentoPrevisto,
              recebido: controller.faturamentoRecebido,
              churn: controller.taxaChurnPrevista,
            ),

            // Aniversariantes do Dia
            if (controller.aniversariantesDeHoje.isNotEmpty)
              ...controller.aniversariantesDeHoje.map((aluno) {
                final actionId = 'birthday_${aluno.id}';
                final isActionLoading = controller.loadingStates[actionId] ?? false;
                return AniversarianteCard(
                  aluno: aluno,
                  isLoading: isActionLoading,
                  onSendCongratulations: () => _openAniversarioModal(context, aluno, controller),
                );
              }),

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

            // Ranking de Assiduidade (Leaderboard)
            LeaderboardWidget(
              topAlunos: controller.rankingAssiduidade,
            ),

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
