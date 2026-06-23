import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../aluno/domain/entities/aluno_entity.dart';

/// 1. AlertaRiscoCard: Card estilizado com aviso de estagnação ou queda de performance
class AlertaRiscoCard extends StatelessWidget {
  final AlunoEntity aluno;
  final VoidCallback onSendIncentive;
  final bool isLoading;

  const AlertaRiscoCard({
    super.key,
    required this.aluno,
    required this.onSendIncentive,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final isEstagnado = aluno.alunoStatus == 'estagnado';
    final alertColor = isEstagnado ? Colors.amber : Colors.orangeAccent;
    final alertText = isEstagnado ? 'Estagnado há 7 dias' : 'Performance em queda';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: alertColor.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: alertColor.withOpacity(0.2), width: 1.5),
      ),
      child: Row(
        children: [
          // Ícone indicador do alerta
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: alertColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isEstagnado ? Icons.warning_amber_rounded : Icons.trending_down_rounded,
              color: alertColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          // Informações do Aluno
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  aluno.nome,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  alertText,
                  style: TextStyle(
                    color: alertColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Botão Enviar Incentivo
          ElevatedButton(
            onPressed: isLoading ? null : onSendIncentive,
            style: ElevatedButton.styleFrom(
              backgroundColor: baseGreen,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 0,
            ),
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      color: Colors.black,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'Incentivar',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// 2. CobrancaCard: Listagem horizontal/vertical curta para alunos inadimplentes
class CobrancaCard extends StatelessWidget {
  final AlunoEntity aluno;
  final VoidCallback onSendCobranca;
  final bool isLoading;

  const CobrancaCard({
    super.key,
    required this.aluno,
    required this.onSendCobranca,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBackgroundAlt,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12, width: 1),
      ),
      child: Row(
        children: [
          // Avatar do aluno
          CircleAvatar(
            radius: 24,
            backgroundImage: const AssetImage('assets/images/profile.png'),
            backgroundColor: baseGreen.withOpacity(0.1),
          ),
          const SizedBox(width: 12),
          // Dados da cobrança
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  aluno.nome,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      'R\$ ${aluno.valorPendente.toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: baseGreen,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: errorColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: errorColor.withOpacity(0.3)),
                      ),
                      child: const Text(
                        'Atrasado',
                        style: TextStyle(
                          color: errorColor,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Botão WhatsApp Cobrança
          IconButton(
            onPressed: isLoading ? null : onSendCobranca,
            icon: isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: baseGreen,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(
                    Icons.chat,
                    color: baseGreen,
                    size: 28,
                  ),
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFF1E2F23),
              padding: const EdgeInsets.all(12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 3. AgendaItemTile: Item minimalista da agenda do dia
class AgendaItemTile extends StatelessWidget {
  final String hora;
  final String nomeAluno;

  const AgendaItemTile({
    super.key,
    required this.hora,
    required this.nomeAluno,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: widgetsColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Horário
          Text(
            hora,
            style: const TextStyle(
              color: baseGreen,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 16),
          // Divisor vertical sutil
          Container(
            height: 16,
            width: 1,
            color: Colors.white24,
          ),
          const SizedBox(width: 16),
          // Nome do aluno
          Expanded(
            child: Text(
              nomeAluno,
              style: const TextStyle(
                color: textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // Indicador de compromisso ativo
          const Icon(
            Icons.chevron_right_rounded,
            color: textTertiary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
