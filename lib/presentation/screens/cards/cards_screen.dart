import 'package:flutter/material.dart';

const List<Map<String, dynamic>> cards = [
  {'Elevation': 0.0, 'Label': 'Elevation 0'},
  {'Elevation': 1.0, 'Label': 'Elevation 1'},
  {'Elevation': 2.0, 'Label': 'Elevation 2'},
  {'Elevation': 3.0, 'Label': 'Elevation 3'},
  {'Elevation': 4.0, 'Label': 'Elevation 4'},
  {'Elevation': 5.0, 'Label': 'Elevation 5'},
];

class CardsScreen extends StatelessWidget {
  static const String name = 'cards_screen';

  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cards Screen')),
      body: _CardsView(),
    );
  }
}

class _CardsView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          //Entonces los ... hacen esto: “Saca cada elemento del iterable y colócalo directamente dentro de la lista de children.”
          //children: [Card(), Card(), Card(), Card(), Card(), Card()],
          ...cards.map(
            (card) =>
                _CardType1(elevation: card['Elevation'], label: card['Label']),
          ),

          ...cards.map(
            (card) =>
                _CardType2(elevation: card['Elevation'], label: card['Label']),
          ),

          ...cards.map(
            (card) =>
                _CardType3(elevation: card['Elevation'], label: card['Label']),
          ),

          ...cards.map(
            (card) =>
                _CardType4(elevation: card['Elevation'], label: card['Label']),
          ),

          SizedBox(height: 50),
          /* ...cards.map(
            (card) =>
                _CardType1(elevation: card['Elevation'], label: card['Label']),
          ),*/
        ],
      ),
    );
  }
}

class _CardType1 extends StatelessWidget {
  final double elevation;
  final String label;

  const _CardType1({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      //color: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {},
              ),
            ),
            Align(alignment: AlignmentGeometry.bottomLeft, child: Text(label)),
          ],
        ),
      ),
    );
  }
}

class _CardType2 extends StatelessWidget {
  final double elevation;
  final String label;

  const _CardType2({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: elevation,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.outline),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      //color: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {},
              ),
            ),
            Align(
              alignment: AlignmentGeometry.bottomLeft,
              child: Text('$label - outline'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardType3 extends StatelessWidget {
  final double elevation;
  final String label;

  const _CardType3({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      elevation: elevation,
      color: colors.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 5, 10, 10),
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {},
              ),
            ),
            Align(
              alignment: AlignmentGeometry.bottomLeft,
              child: Text('$label - filled'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardType4 extends StatelessWidget {
  final double elevation;
  final String label;

  const _CardType4({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      //recorta los bordes de la imagen que salen del card
      clipBehavior: Clip.hardEdge,
      elevation: elevation,
      color: colors.surfaceContainerHighest,
      child: Stack(
        children: [
          Image.network(
            'https://picsum.photos/id/${elevation.toInt()}/600/350',
            height: 350,
            fit: BoxFit.cover,
          ),

          Align(
            alignment: AlignmentGeometry.topRight,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: IconButton(
                icon: Icon(Icons.more_vert_outlined),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
