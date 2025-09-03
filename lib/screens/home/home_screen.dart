import 'package:checkpoint04_moda_rm98300_rm98157/data/user_settings_repository.dart';
import 'package:checkpoint04_moda_rm98300_rm98157/model/team.dart';
import 'package:checkpoint04_moda_rm98300_rm98157/routes.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final userSettingsRepository = UserSettingsRepository();
  Future<Team?>? _future;

  final List<Map<String, String>> relevantTeams = [
    {'name': 'Flamengo', 'logo': 'assets/images/flamengo.png'},
    {'name': 'Palmeiras', 'logo': 'assets/images/palmeiras.png'},
    {'name': 'São Paulo', 'logo': 'assets/images/sao_paulo.png'},
    {'name': 'Corinthians', 'logo': 'assets/images/corinthians.png'},
    {'name': 'Santos', 'logo': 'assets/images/santos.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Time Favorito'),
        actions: [
          IconButton(
            tooltip: 'Trocar time',
            icon: const Icon(Icons.swap_horiz),
            onPressed: _goSelect,
          ),
        ],
      ),
      body: FutureBuilder<Team?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final team = snapshot.data;
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Card(
                    elevation: 2,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: _goSelect,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              team == null
                                  ? 'assets/images/generico.png'
                                  : team.logo,
                              width: 160,
                              height: 160,
                              fit: BoxFit.contain,
                            ),
                          ),
                          if (team != null)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: EdgeInsets.all(4.0),
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  onPressed: _removeFavorite,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    team == null
                        ? 'Você ainda não escolheu seu time favorito.\nClique na imagem acima.'
                        : team.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    'Times Mais Relevantes',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  Column(
                    children: relevantTeams.map((teamData) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          vertical: 8.0,
                          horizontal: 16.0,
                        ),
                        child: ListTile(
                          leading: Image.asset(
                            teamData['logo']!,
                            width: 50,
                            height: 50,
                            fit: BoxFit.contain,
                          ),
                          title: Text(teamData['name']!),
                          trailing: const Icon(Icons.arrow_forward),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _future = userSettingsRepository.getTeam();
  }

  Future<void> _goSelect() async {
    await Navigator.pushNamed(context, Routes.select);
    setState(_reload);
  }

  Future<void> _removeFavorite() async {
    await userSettingsRepository.clearTeam();
    setState(_reload);
  }
}
