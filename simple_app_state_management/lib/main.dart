import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static final ColorScheme colorScheme = ColorScheme.fromSeed(
    seedColor: Colors.yellow, 
    brightness: Brightness.light,
  );

  static final TextStyle titleStyle = TextStyle(
    color: Colors.black,
    fontFamily: GoogleFonts.luckiestGuy().fontFamily,
    fontSize: 28,
  );

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Set<String> selectedItems = {};  

  addItem(String item) {
    setState(() {
      selectedItems.add(item);
    });
  }

  deleteItem(String item) {
    setState(() {
      selectedItems.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: MyApp.colorScheme,
        useMaterial3: true,
      ),
      home: MyCatalog(selectedItems: selectedItems, addItem: addItem, deleteItem: deleteItem),
    );
  }
}

class MyCatalog extends StatefulWidget {
  MyCatalog({super.key, this.selectedItems, this.addItem, this.deleteItem});

  final String title = 'Catalog';
  final selectedItems;
  final addItem;
  final deleteItem;

  @override
  State<MyCatalog> createState() => _MyCatalogState();
}

class _MyCatalogState extends State<MyCatalog> {

  static const Map<String, Color> colorMap = {
    'Red': Colors.red,
    'Pink': Colors.pink,
    'Purple': Colors.purple,
    'DeepPurple': Colors.deepPurple,
    'Indigo': Colors.indigo,
    'Blue': Colors.blue,
    'LightBlue': Colors.lightBlue,
    'Cyan': Colors.cyan,
    'Teal': Colors.teal,
    'Green': Colors.green,
    'LightGreen': Colors.lightGreen,
    'Lime': Colors.lime,
    'Yellow': Colors.yellow,
    'Amber': Colors.amber,
    'Orange': Colors.orange,
    'DeepOrange': Colors.deepOrange,
    'Brown': Colors.brown,
    'Grey': Colors.grey,
    'BlueGrey': Colors.blueGrey,

    // Accent 컬러
    'RedAccent': Colors.redAccent,
    'BlueAccent': Colors.blueAccent,
    'AmberAccent': Colors.amberAccent,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        title: Text(
          widget.title, 
          style: MyApp.titleStyle,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MyCart(selectedItems: widget.selectedItems)));
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: colorMap.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(15.0, 5.0, 20.0, 5.0),
            child: Row(
              children: [
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: colorMap.values.elementAt(index),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                    ),
                    SizedBox(width: 20),
                    Text(
                      colorMap.keys.elementAt(index), 
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      )
                    ),
                  ]
                ),
                if (!widget.selectedItems.contains(colorMap.keys.elementAt(index))) 
                  TextButton(
                    onPressed: () {
                      widget.addItem(colorMap.keys.elementAt(index).toString());
                      print("현재 : ${widget.selectedItems}");
                    }, 
                    child: Text(
                      'ADD', 
                      style: TextStyle(
                        color: Colors.black,
                      )
                    )
                  )
                else
                  IconButton(
                    onPressed: () {
                      print("colormap: ${colorMap.keys.elementAt(index)}");
                      widget.deleteItem(colorMap.keys.elementAt(index));
                      print("현재 : ${widget.selectedItems}");
                    },
                    icon: Icon(Icons.check),
                  ),
              ],
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            ),
          );
        },
      )
    );
  }
}

class MyCart extends StatefulWidget {
  const MyCart({super.key, this.selectedItems});

  final selectedItems;

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Cart',
          style: MyApp.titleStyle,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MyCart(selectedItems: widget.selectedItems)));
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Center(
        child: ListView.builder(
          itemCount: widget.selectedItems.length,
          itemBuilder: (context, index) {
            return Text(widget.selectedItems.elementAt(index));
          },
        ),
      ),
    );
  }
}