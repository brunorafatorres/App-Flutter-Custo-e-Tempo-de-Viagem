import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Telaprincipal extends StatefulWidget {
  const Telaprincipal({super.key});

  @override
  State<Telaprincipal> createState() => _TelaprincipalState();
}

class _TelaprincipalState extends State<Telaprincipal> {
  
  final TextEditingController _distanciaController = TextEditingController();
  final TextEditingController _precoCombustivelController = TextEditingController();
  final TextEditingController _consumoController = TextEditingController();
  final TextEditingController _velocidadeMediaController = TextEditingController();

  double _custoViagem = 0.0;
  double _tempoViagem = 0.0;

  void _calcularCustoTempo() {
    final distancia = double.tryParse(_distanciaController.text) ?? 0.0;
    final precoCombustivel = double.tryParse(_precoCombustivelController.text) ?? 0.0;
    final consumo = double.tryParse(_consumoController.text) ?? 0.0;
    final velocidadeMedia = double.tryParse(_velocidadeMediaController.text) ?? 0.0;

    if (distancia > 0 && precoCombustivel > 0 && consumo > 0) {
      setState(() {
        _custoViagem = (distancia / consumo) * precoCombustivel;
      });
    }
  
    if (distancia > 0 && velocidadeMedia > 0) {
      setState(() {
        _tempoViagem = distancia / velocidadeMedia;
      });
    }
  }

  void _limparCampos() {
    setState(() {
      _distanciaController.clear();
      _precoCombustivelController.clear();
      _consumoController.clear();
      _velocidadeMediaController.clear();
      _custoViagem = 0.0;
      _tempoViagem = 0.0;
    });
  }

  String _formatarTempo(double horas) {
    final horasInt = horas.floor();
    final minutos = ((horas - horasInt) * 60).round();
    
    if (horasInt > 0) {
      return '$horasInt h $minutos min';
    } else {
      return '$minutos min';
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Custo e Tempo de Viagem"),
          centerTitle: true,
          backgroundColor: Color.fromARGB(255, 66, 5, 5),
          foregroundColor: Colors.white,
        ),
        body: Container(
          width: double.infinity,
          margin: EdgeInsets.all(30),
          child: Column(
            children: [
              TextField(
                controller: _distanciaController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Distancia (km)",
                  hintText: "Digite a distancia em kilómetros",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.directions)
                ),
              ),

              SizedBox(
                height: 16
              ),

              TextField(
                controller: _precoCombustivelController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Preco do combustivel (R/L)",
                  hintText: "Digite o preco por litro",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monetization_on)
                ),
              ),

              SizedBox(
                height: 16
              ),

               TextField(
                controller: _consumoController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Consumo do veículo (km/L)",
                  hintText: "Digite o preco por litro",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.local_gas_station)
                ),
              ),
              
              SizedBox(
                height: 16
                ),

                TextField(
                controller: _velocidadeMediaController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Velocidade média (km/h)",
                  hintText: "Digite a velocidade média",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.speed)
                ),
              ),

              SizedBox(height: 16),

                    ElevatedButton(
                      onPressed: _calcularCustoTempo,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  Color.fromARGB(255, 19, 255, 58),
                        foregroundColor: Colors.white,
                      ),
                      child:  Text(
                        'Calcular',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),

                    SizedBox(height: 16),

                    ElevatedButton(
                    onPressed: _limparCampos,
                    style: ElevatedButton.styleFrom(
                        backgroundColor:  Color.fromARGB(255, 255, 39, 39),
                        foregroundColor: Colors.white,
                      ),
                      child:  Text(
                        'Limpar',
                        style: TextStyle(fontSize: 16),
                      ), 
                    ),

              SizedBox(height: 32),

                      Text(
                        'Resultados da Viagem',
                        style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color:Color.fromARGB(255, 66, 5, 5),
                        ),
                      ),

              SizedBox(height: 16),
                      
                      Row(
                        children: [
                          Icon(Icons.attach_money, color: Colors.green),
                          SizedBox(width: 8),
                          Text(
                            'Custo estimado:',
                            style: TextStyle(fontSize: 16),
                          ),
                          Spacer(),
                          Text(
                            'R\$$_custoViagem',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),

                      
                SizedBox(height: 12),
                      
                      Row(
                        children: [
                          Icon(Icons.access_time, color:Color.fromARGB(255, 66, 5, 5)),
                          SizedBox(width: 8),
                          Text(
                            'Tempo estimado:',
                            style: TextStyle(fontSize: 16),
                          ),
                          Spacer(),
                          Text(
                            _formatarTempo(_tempoViagem),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 66, 5, 5),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
              
          ),
      );
  }
}
     