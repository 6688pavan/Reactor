import 'package:flutter/material.dart';
import '../widgets/filter_chip_bar.dart';
import '../widgets/facility_marker.dart';
import '../widgets/sos_pin.dart';
import '../widgets/map_heatmap_layer.dart';
import '../widgets/sos_details_card.dart';
import '../widgets/legend_card.dart';

class MapView extends StatefulWidget {
  const MapView({Key? key}) : super(key: key);
  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  String filter = 'all';
  Map<String, IconData> filterIcons = {
    'all': Icons.location_pin,
    'food': Icons.restaurant,
    'shelter': Icons.home,
    'water': Icons.opacity,
    'medical': Icons.healing,
    'clothes': Icons.checkroom,
  };
  List<Map<String, dynamic>> sosPoints = [
    {'id':1,'type':'medical','urgency':'high','x':0.75,'y':0.3,'name':'Sarah Johnson','distance':'0.5 km'},
    {'id':2,'type':'food','urgency':'medium','x':0.45,'y':0.5,'name':'Michael Chen','distance':'1.2 km'},
    {'id':3,'type':'shelter','urgency':'high','x':0.65,'y':0.65,'name':'Emma Williams','distance':'0.8 km'},
    {'id':4,'type':'water','urgency':'medium','x':0.3,'y':0.4,'name':'David Brown','distance':'1.5 km'},
    {'id':5,'type':'clothes','urgency':'low','x':0.8,'y':0.75,'name':'Lisa Anderson','distance':'2.1 km'},
    {'id':6,'type':'medical','urgency':'high','x':0.55,'y':0.25,'name':'James Wilson','distance':'1.8 km'},
  ];
  List<Map<String, dynamic>> facilities = [
    {'type':'team','x':0.2,'y':0.8,'label':'Rescue Team Alpha'},
    {'type':'depot','x':0.85,'y':0.2,'label':'Supply Depot'},
    {'type':'shelter','x':0.5,'y':0.85,'label':'Emergency Shelter'},
  ];
  Map<String, dynamic>? selectedPoint;

  @override
  Widget build(BuildContext context) {
    final filters = [
      FilterChipItem(id:'all',label:'All',icon:filterIcons['all']!),
      FilterChipItem(id:'food',label:'Food',icon:filterIcons['food']!),
      FilterChipItem(id:'shelter',label:'Shelter',icon:filterIcons['shelter']!),
      FilterChipItem(id:'water',label:'Water',icon:filterIcons['water']!),
      FilterChipItem(id:'medical',label:'Medical',icon:filterIcons['medical']!),
      FilterChipItem(id:'clothes',label:'Clothes',icon:filterIcons['clothes']!),
    ];
    var filteredSos = filter == 'all'
        ? sosPoints
        : sosPoints.where((p)=>p['type']==filter).toList();
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(children: [
              // Gradient header
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Live Map',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:20)),
                        Text('${filteredSos.length} active SOS',style:TextStyle(color:Colors.blue[50],fontSize:13)),
                      ],
                    ),
                    IconButton(
                      onPressed: (){}, icon: Icon(Icons.navigation, color: Colors.white)),
                  ],
                ),
              ),
              // Filter bar
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 3),
                child: FilterChipBar(
                  filters: filters,
                  selectedId: filter,
                  onSelected: (v)=> setState(()=>filter=v),
                ),
              ),
              // MAP AREA
              Expanded(
                child: LayoutBuilder(
                  builder: (ctx, constraints) {
                    final width = constraints.maxWidth;
                    final height = constraints.maxHeight;
                    return Stack(
                      children: [
                        // MAP BG pattern
                        Container(
                          width: width, height: height,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFE3F2FD), Color(0xFFF1F8E9), Color(0xFFE3F2FD)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: CustomPaint(
                            painter: _GridPatternPainter(),
                          ),
                        ),
                        const MapHeatmapLayer(),
                        // Facility markers
                        ...facilities.map((f) => FacilityMarker(
                          type: f['type'], label: f['label'],
                          x: width*f['x'], y: height*f['y'],
                        )),
                        // SOS Pins
                        ...filteredSos.map((p)=>
                          SOSPin(
                            x: width*p['x'], y: height*p['y'], urgency: p['urgency'],
                            onTap: ()=>setState(()=>selectedPoint=p),
                          ),
                        ),
                        // Current location pin
                        Positioned(
                          left: width/2-16,top: height/2-16,
                          child: Column(
                            children:[
                              Container(
                                width:32, height:32,
                                decoration: BoxDecoration(
                                  color:Colors.green, shape:BoxShape.circle,
                                  border: Border.all(width:3,color:Colors.white)),
                                child: const Icon(Icons.person_pin_circle, color:Colors.white),
                              ),
                            ])),
                        // Legend (absolute)
                        Positioned(
                          top: 26,right: 8,
                          child: const LegendCard(),
                        ),
                        // POPUP: if selected
                        if(selectedPoint!=null)
                          Positioned(
                            bottom: 10, left: 8, right: 8,
                            child: SOSDetailsCard(
                              name: selectedPoint!['name'],
                              type: selectedPoint!['type'],
                              urgency: selectedPoint!['urgency'],
                              distance: selectedPoint!['distance'],
                              onClose: ()=>setState(()=>selectedPoint=null),
                              onViewDetails: (){/*open details page*/},
                              onNavigate: (){/*navigation logic*/},
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

class _GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1;
    for (double i = 0; i < size.width; i += 40) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double j = 0; j < size.height; j += 40) {
      canvas.drawLine(Offset(0, j), Offset(size.width, j), paint);
    }
  }
  @override bool shouldRepaint(_GridPatternPainter old) => false;
}
