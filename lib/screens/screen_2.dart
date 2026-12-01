import 'package:material_ui/material_ui.dart';
import 'package:untitled/screens/screen_3.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _workController = TextEditingController();

  bool apagado = false;
  bool aceptado = false;
  bool aceptado2 = false;
  bool aceptado3 = false;
  RangeValues _rangoSalario = const RangeValues(20, 40);

  @override
  void dispose() {
    _workController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sharing opportunities',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 25.0,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(width: 0.25)),
              ),
              child: Form(
                key: _formKey,
                child: TextFormField(
                  controller: _workController,
                  decoration: const InputDecoration(
                    hintText: 'Job Title',
                    border: InputBorder.none,
                  ),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter the job title';
                    }
                    return null;
                  },
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(width: 0.5, color: Colors.grey)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Remote'),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  const Text('Coding experience in'),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Flutter'),
                      Checkbox(
                        value: aceptado,
                        onChanged: (value) {
                          setState(() {
                            aceptado = value ?? false;
                          });
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Android'),
                      Checkbox(
                        value: aceptado2,
                        onChanged: (value) {
                          setState(() {
                            aceptado2 = value ?? false;
                          });
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('iOS'),
                      Checkbox(
                        value: aceptado3,
                        onChanged: (value) {
                          setState(() {
                            aceptado3 = value ?? false;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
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
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final List<String> tecnologias = [
                          if (aceptado) 'Flutter',
                          if (aceptado2) 'Android',
                          if (aceptado3) 'iOS',
                        ];

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Screen3(
                              work: _workController.text.trim(),
                              remote: apagado,
                              tecnologias: tecnologias,
                              salary: _rangoSalario,
                            ),
                          ),
                        );
                      }
                    },
                    child: const Text('Ver Detalles'),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}