import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../aluno/domain/entities/aluno_entity.dart';

/// 1. FinancialKpiCard: Painel com faturamento previsto, recebido (barra de progresso) e churn.
class FinancialKpiCard extends StatelessWidget {
  final double previsto;
  final double recebido;
  final double churn;

  const FinancialKpiCard({
    super.key,
    required this.previsto,
    required this.recebido,
    required this.churn,
  });

  @override
  Widget build(BuildContext context) {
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
}

/// 2. AniversarianteCard: Bloco compacto com ícone de bolo, gradiente e botão.
class AniversarianteCard extends StatelessWidget {
  final AlunoEntity aluno;
  final VoidCallback onSendCongratulations;
  final bool isLoading;

  const AniversarianteCard({
    super.key,
    required this.aluno,
    required this.onSendCongratulations,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF1E1C24),
            const Color(0xFF2C1E3C).withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF5D3E82).withOpacity(0.4), width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF2C1E3C),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.purpleAccent.withOpacity(0.3)),
            ),
            child: const Icon(
              Icons.cake_rounded,
              color: Colors.purpleAccent,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  aluno.nome,
                  style: const TextStyle(
                    color: textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Faz aniversário hoje! 🎉',
                  style: TextStyle(
                    color: textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: isLoading ? null : onSendCongratulations,
            style: ElevatedButton.styleFrom(
              backgroundColor: baseGreen,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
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
                    'Enviar Parabéns',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// 3. LeaderboardWidget: Ranking vertical do Top 3 de assiduidade na semana.
class LeaderboardWidget extends StatelessWidget {
  final List<AlunoEntity> topAlunos;

  const LeaderboardWidget({
    super.key,
    required this.topAlunos,
  });

  @override
  Widget build(BuildContext context) {
    if (topAlunos.isEmpty) return const SizedBox.shrink();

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
          ...topAlunos.asMap().entries.map((entry) {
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
}
