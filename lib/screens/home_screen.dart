import 'package:flutter/material.dart';
import '../widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool mostrarOfertas = true;
  bool incluirBebida = false;
  bool incluirPostre = false;

  String tipoEntrega = 'Domicilio';
  String comentarios = '';

  final List<Map<String, dynamic>> foodItems = [
    {'name': 'Hamburguesa', 'price': '\$5.99', 'rating': 4.5},
    {'name': 'Pizza', 'price': '\$8.99', 'rating': 4.8},
    {'name': 'Hot Dog', 'price': '\$3.99', 'rating': 4.2},
    {'name': 'Tacos', 'price': '\$6.99', 'rating': 4.6},
    {'name': 'Papas Fritas', 'price': '\$2.99', 'rating': 4.3},
    {'name': 'Sandwich', 'price': '\$4.99', 'rating': 4.4},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Fast Food'),
        actions: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Center(
                child: Text('Ofertas',
                    style: TextStyle(color: Colors.white70, fontSize: 12))),
          ),
          Switch(
            value: mostrarOfertas,
            activeColor: Colors.green,
            onChanged: (value) {
              setState(() {
                mostrarOfertas = value;
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      drawer: Drawer(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(40),
              color: Colors.black,
              width: double.infinity,
              child: const Center(
                child: Column(
                  children: [
                    Icon(Icons.fastfood, size: 50, color: Colors.white),
                    SizedBox(height: 10),
                    Text('Menú',
                        style: TextStyle(color: Colors.white, fontSize: 20)),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckboxListTile(
                      title: const Text('Incluir Bebida'),
                      value: incluirBebida,
                      activeColor: Colors.green,
                      onChanged: (value) {
                        setState(() => incluirBebida = value!);
                      },
                    ),
                    CheckboxListTile(
                      title: const Text('Incluir Postre'),
                      value: incluirPostre,
                      activeColor: Colors.green,
                      onChanged: (value) {
                        setState(() => incluirPostre = value!);
                      },
                    ),

                    const SizedBox(height: 20),

                    RadioListTile(
                      title: const Text('Domicilio'),
                      value: 'Domicilio',
                      groupValue: tipoEntrega,
                      activeColor: Colors.green,
                      onChanged: (value) =>
                          setState(() => tipoEntrega = value!),
                    ),
                    RadioListTile(
                      title: const Text('Recoger'),
                      value: 'Recoger',
                      groupValue: tipoEntrega,
                      activeColor: Colors.green,
                      onChanged: (value) =>
                          setState(() => tipoEntrega = value!),
                    ),

                    const SizedBox(height: 20),

                    TextField(
                      decoration: const InputDecoration(
                        labelText: 'Comentarios',
                        border: OutlineInputBorder(),
                      ),
                      cursorColor: Colors.black,
                      onChanged: (value) => comentarios = value,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Container(
            color: Colors.green,
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Bienvenido',
                    style: TextStyle(color: Colors.white, fontSize: 20)),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                  ),
                  child: const Text('Carrito'),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Todas'),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Burgers'),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Pizzas'),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ofertas',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SizedBox(
                  height: 140,
                  child: GridView.builder(
                    scrollDirection: Axis.horizontal,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 260,
                    ),
                    itemCount: foodItems.length,
                    itemBuilder: (context, i) {
                      final item = foodItems[i];
                      return Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQnGCpOwvNaHQ4SHAoCwSNj65F5AlurIZGrBQ&s',
                                width: 92,
                                height: 92,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(item['name'],
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 6),
                                  Text(item['price'],
                                      style: const TextStyle(
                                          color: Colors.green,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: foodItems.length,
              itemBuilder: (context, index) {
                return Container(
                  decoration: mostrarOfertas
                      ? BoxDecoration(
                          color: Colors.green[700],
                          borderRadius: BorderRadius.circular(12),
                        )
                      : null,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: FoodCard(
                    name: foodItems[index]['name'],
                    price: foodItems[index]['price'],
                    rating: foodItems[index]['rating'],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
