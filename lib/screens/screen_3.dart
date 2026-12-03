import 'package:material_ui/material_ui.dart';

class Screen3 extends StatelessWidget {
  final String work;
  final bool remote;
  final List<String> tecnologias;
  final RangeValues salary;

  const Screen3({
    super.key,
    required this.work,
    required this.remote,
    required this.tecnologias,
    required this.salary,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SizedBox.expand(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(work),
              Text(remote ? '100% remoto' : 'Presencial'),
              Text(
                tecnologias.isNotEmpty
                    ? 'Experiencia en: ${tecnologias.join(', ')}'
                    : 'Sin experiencia',
              ),
              Text(
                'Salario: ${salary.start.round()}€ - ${salary.end.round()}€',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
