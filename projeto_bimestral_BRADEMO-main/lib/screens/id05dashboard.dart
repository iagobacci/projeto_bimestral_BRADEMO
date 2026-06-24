import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      bottomNavigationBar: _bottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 20),
              _agendaCard(),
              const SizedBox(height: 20),
              _alertaCard(),
              const SizedBox(height: 20),
              _statsRow(),
            ],
          ),
        ),
      ),
    );
  }

  // HEADER

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // TEXTO
              const Text(
                "Dashboard",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              // ÍCONES DIREITA
              Row(
                children: [
                  //  LUPA
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.white),
                    onPressed: () {},
                  ),

                  Stack(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.notifications,
                          color: Colors.white,
                        ),
                        onPressed: () {},
                      ),

                      // BOLINHA VERMELHA
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            "3", // número de notificações
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // Avatar + nome lado a lado
          Row(
            children: [
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 12),

              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Bem-vindo de Volta!",
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Personal Demo",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            "Dashboard",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const Text.rich(
            TextSpan(
              text: "Seu dia, seus alunos, seus ",
              children: [
                TextSpan(
                  text: "resultados.",
                  style: TextStyle(color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // AGENDA
  Widget _agendaCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Agenda do Dia",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text("21 de Maio, 2025", style: TextStyle(color: Colors.green)),
            ],
          ),
          const SizedBox(height: 12),
          _agendaItem("08:00", "João Pedro", "Treino Funcional", "confirmado"),
          _agendaItem("10:00", "Maria Silva", "Musculação", "confirmado"),
          _agendaItem(
            "14:00",
            "Lucas Almeida",
            "Avaliação Física",
            "confirmado",
          ),
          _agendaItem("16:00", "Ana Beatriz", "Pilates", "pendente"),
          _agendaItem(
            "18:00",
            "Carlos Eduardo",
            "Treino Funcional",
            "cancelado",
          ),
        ],
      ),
    );
  }

  Widget _agendaItem(String hora, String nome, String tipo, String status) {
    Color color;

    switch (status) {
      case "confirmado":
        color = Colors.green;
        break;
      case "pendente":
        color = Colors.orange;
        break;
      default:
        color = Colors.grey;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            hora,
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nome),
                Text(tipo, style: const TextStyle(color: Colors.white54)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(status, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }

  // ALERTA
  Widget _alertaCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Atenção",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 10),
          _alertaItem(
            "Rafael Souza",
            "Sem evolução há 7 dias",
            "-2.3%",
            "assets/images/rafaelimg.jpg",
          ),

          _alertaItem(
            "Juliana Martins",
            "Sem evolução há 6 dias",
            "-1.8%",
            "assets/images/julianaimg.jpg",
          ),

          _alertaItem(
            "Bruno Ferreira",
            "Sem evolução há 5 dias",
            "-1.2%",
            "assets/images/brunoimg.jpg",
          ),
        ],
      ),
    );
  }

  Widget _alertaItem(String nome, String desc, String queda, String imagem) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(radius: 18, backgroundImage: AssetImage(imagem)),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nome),
                Text(desc, style: const TextStyle(color: Colors.white54)),
              ],
            ),
          ),

          Text(queda, style: const TextStyle(color: Colors.red)),
        ],
      ),
    );
  }

  // STATS
  Widget _statsRow() {
    return Row(
      children: [
        Expanded(child: _statCard("Alunos Ativos", "128", "+12")),
        const SizedBox(width: 10),
        Expanded(child: _statCard("Treinos Hoje", "24", "+3")),
        const SizedBox(width: 10),
        Expanded(child: _statCard("Calorias", "1.250", "+180")),
      ],
    );
  }

  Widget _statCard(String title, String value, String change) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Text(change, style: const TextStyle(color: Colors.green)),
        ],
      ),
    );
  }

  // NAVBAR
  Widget _bottomNav() {
    return BottomNavigationBar(
      backgroundColor: Colors.black,
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.white54,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Início"),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "Alunos"),
        BottomNavigationBarItem(
          icon: Icon(Icons.fitness_center),
          label: "Treinos",
        ),
        BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "Mais"),
      ],
    );
  }

  // DECORAÇÃO PADRÃO
  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF1A1A1A),
      borderRadius: BorderRadius.circular(16),
    );
  }
}
