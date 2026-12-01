import 'package:material_ui/material_ui.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  final ScrollController _scrollController = ScrollController();
  bool apagado = true;
  bool aceptado = false;
  bool aceptado2 = false;
  bool aceptado3 = false;
  RangeValues _rangoSalario = const RangeValues(20, 40);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sharing opportunities',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          spacing: 25.0,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(width: 0.5)),
              ),
              child: Form(
                child: TextFormField(
                  decoration: const InputDecoration(hintText: 'Job title'),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'please enter the job title';
                    }
                    return null;
                  },
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(width: 0.5)),
              ),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text('Remote'),
                  Switch(
                    value: apagado,
                    activeThumbColor: Colors.lightBlueAccent,
                    onChanged: (value) {
                      setState(() {
                        apagado = value;
                      });
                    },
                  ),
                ],
              ),
            ),
            Container(
              child: Column(
                children: [
                  Center(child: Text('Coding experience in')),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text('Flutter'),
                        Checkbox(
                          value: aceptado,
                          onChanged: (value) {
                            setState(() {
                              aceptado = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text('Android'),
                        Checkbox(
                          value: aceptado2,
                          onChanged: (value) {
                            setState(() {
                              aceptado2 = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 100.0),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Text('iOS'),
                        Checkbox(
                          value: aceptado3,
                          onChanged: (value) {
                            setState(() {
                              aceptado3 = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  const Text('Salary'),
                  RangeSlider(
                    values: _rangoSalario,
                    min: 0,
                    max: 100,
                    divisions: 10,
                    activeColor: Colors.blue,
                    inactiveColor: Colors.lightBlue.shade100,
                    labels: RangeLabels(
                      '${_rangoSalario.start.round()}',
                      '${_rangoSalario.end.round()}',
                    ),
                    onChanged: (RangeValues nuevosValores) {
                      setState(() {
                        _rangoSalario = nuevosValores;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
