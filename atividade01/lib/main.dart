import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Saúde',
      home: TelaCalculadora(),
    );
  }
}

class TelaCalculadora extends StatefulWidget {
  @override
  _TelaCalculadoraState createState() => _TelaCalculadoraState();
}

class _TelaCalculadoraState extends State<TelaCalculadora> {
  TextEditingController idadeController = TextEditingController();
  TextEditingController pesoController = TextEditingController();
  TextEditingController alturaController = TextEditingController();

  String generoSelecionado = 'Masculino';
  String? nivelAtividade;
  double? resultado;

  Map<String, double> fatores = {
    'Sedentário (pouco ou nenhum exercício)': 1.2,
    'Levemente ativo (1 a 3 dias por semana)': 1.375,
    'Moderadamente ativo (3 a 5 dias por semana)': 1.55,
    'Altamente ativo (5 a 6 dias por semana)': 1.725,
    'Extremamente ativo (diariamente ou 2x por dia)': 1.9,
  };

  void calcular() {
    if (idadeController.text.isEmpty ||
        pesoController.text.isEmpty ||
        alturaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Preencha todos os campos!')),
      );
      return;
    }

    if (nivelAtividade == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selecione o nível de atividade!')),
      );
      return;
    }

    double idade = double.parse(idadeController.text);
    double peso = double.parse(pesoController.text);
    double altura = double.parse(alturaController.text);
    double fta = fatores[nivelAtividade]!;

    double tmb;

    if (generoSelecionado == 'Masculino') {
      tmb = fta * (66 + (13.7 * peso) + (5 * altura) - (6.8 * idade));
    } else {
      tmb = fta * (655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade));
    }

    setState(() {
      resultado = tmb;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculadora de TMB'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: idadeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Idade (anos)',
                hintText: 'Ex: 30',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: pesoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Peso (kg)',
                hintText: 'Ex: 75',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: alturaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Altura (cm)',
                hintText: 'Ex: 170',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Selecione o Gênero:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            RadioListTile(
              title: Text('Masculino'),
              value: 'Masculino',
              groupValue: generoSelecionado,
              onChanged: (value) {
                setState(() {
                  generoSelecionado = value!;
                });
              },
            ),
            RadioListTile(
              title: Text('Feminino'),
              value: 'Feminino',
              groupValue: generoSelecionado,
              onChanged: (value) {
                setState(() {
                  generoSelecionado = value!;
                });
              },
            ),
            SizedBox(height: 8),
            Text(
              'Nível de Atividade Física:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            DropdownButton<String>(
              isExpanded: true,
              hint: Text('Selecione seu nível de atividade...'),
              value: nivelAtividade,
              items: fatores.keys.map((String nivel) {
                return DropdownMenuItem<String>(
                  value: nivel,
                  child: Text(nivel),
                );
              }).toList(),
              onChanged: (String? valor) {
                setState(() {
                  nivelAtividade = valor;
                });
              },
            ),
            SizedBox(height: 16),
            Center(
              child: ElevatedButton(
                onPressed: calcular,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
                child: Text(
                  'CALCULAR',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    'Resultado da TMB:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    resultado != null
                        ? '${resultado!.toStringAsFixed(1)} kcal/dia'
                        : '___ kcal/dia',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    resultado != null ? '' : 'Clique para calcular',
                    style: TextStyle(color: Colors.grey),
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