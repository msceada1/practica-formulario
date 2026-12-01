import 'package:material_ui/material_ui.dart';


class Screen3 extends StatelessWidget {
  final String work;
  final bool remote ;
  final List<String> tecnologias;
  final RangeValues salary;
  const Screen3({super.key, required this.work, required this.remote, required this.tecnologias, required this.salary});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text('Details'),),
      body: Center(
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text(work),
            Text(remote == true ? '100% remoto' : 'presencial'),
            Text( tecnologias.isNotEmpty ? 'experiencia en: ${tecnologias.join(',')}' : 'sin experiencia'),
            Text('Salario: ${salary.start.round()}€ - ${salary.end.round()}€'),
          ],
        ),
      ),
    );
  }
}

