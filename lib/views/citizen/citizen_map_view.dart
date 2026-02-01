import 'package:flutter/material.dart';

class CitizenMapView extends StatefulWidget {
  const CitizenMapView({Key? key}) : super(key: key);
  @override
  State<CitizenMapView> createState() => _CitizenMapViewState();
}

class _CitizenMapViewState extends State<CitizenMapView> {
  bool showLayers = false;
  Map<String, bool> layers = {
    'Rainfall': true,
    'Drainage': false,
    'River Overflow': true,
    'Reports': true,
  };

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Map BG and overlays
        Column(
          children: [
            // Header
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(6,18,6,11),
              child: Row(
                children: [
                  BackButton(color: Colors.grey.shade700),
                  const SizedBox(width:5),
                  const Text('Flood Forecast Map',style:TextStyle(fontWeight:FontWeight.bold, fontSize:17)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.layers,color:Colors.blue),
                    onPressed: ()=>setState(()=>showLayers=!showLayers),
                  ),
                ],
              ),
            ),
            // Map container (flex)
            Expanded(
              child: LayoutBuilder(builder: (ctx,constraints){
                final width = constraints.maxWidth;
                final height = constraints.maxHeight;
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    // Heatmap BG, grid
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(colors:[Color(0xFFE3F2FD),Color(0xFFF1F8E9)],begin:Alignment.topLeft,end:Alignment.bottomRight),
                      ),
                    ),
                    CustomPaint(
                      size: Size(width,height),
                      painter: _CitizenMapGridPainter(),
                    ),
                    // Zones
                    if(layers['Rainfall']==true)
                      Positioned(left:width*0.23, top:height*0.22, child: _ZoneCircle(size:110, color: Colors.red.withOpacity(0.30))),
                    if(layers['River Overflow']==true)
                      Positioned(right:width*0.23, top:height*0.49, child: _ZoneCircle(size:140, color: Colors.orange.withOpacity(0.25))),
                    Positioned(left:width*0.33, bottom:height*0.24, child: _ZoneCircle(size:90, color: Colors.yellow.withOpacity(0.22))),
                    // Pins and user (simulate)
                    if(layers['Reports']==true)...[
                      Positioned(left: width*0.32, top: height*0.33, child: _PinCircle(color:Colors.red, label:'Water 4ft')), // red pin
                      Positioned(right: width*0.29, top: height*0.52, child: _PinCircle(color:Colors.orange, label:'Blocked Rd')), // orange
                      Positioned(left: width*0.50, bottom: height*0.34, child: _PinCircle(color:Colors.blue, label:'You',icon:Icons.place)), //user
                    ],
                    // Legend box
                    Positioned(
                      top:16, left:16,
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment:CrossAxisAlignment.start,
                            children: [
                              const Text('Flood Severity',style:TextStyle(fontSize: 11)),
                              Row(children:[_LegendDot(color:Colors.red),const SizedBox(width:4),const Text('High Risk',style:TextStyle(fontSize:11))]),
                              Row(children:[_LegendDot(color:Colors.orange),const SizedBox(width:4),const Text('Moderate',style:TextStyle(fontSize:11))]),
                              Row(children:[_LegendDot(color:Colors.yellow),const SizedBox(width:4),const Text('Low Risk',style:TextStyle(fontSize:11))]),
                              Row(children:[_LegendDot(color:Colors.green),const SizedBox(width:4),const Text('Safe',style:TextStyle(fontSize:11))]),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // +Report Floating btn
                    Positioned(
                      bottom:24, right:16,
                      child: FloatingActionButton(
                        heroTag: "map_add",
                        shape:const CircleBorder(),backgroundColor:Colors.blue,onPressed:(){},child:const Icon(Icons.add)),
                    ),
                    if(showLayers)
                      Positioned(
                        top: 65, right: 20,
                        child: Material(
                          color:Colors.transparent,
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                crossAxisAlignment:CrossAxisAlignment.start,
                                children: [
                                  const Text('Map Layers',style:TextStyle(fontWeight:FontWeight.bold)),
                                  const SizedBox(height:11),
                                  ...layers.keys.map((l)=>Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children:[
                                      Text(l,style:const TextStyle(fontSize:13)),
                                      Checkbox(value: layers[l] == true, onChanged: (v) => setState(() => layers[l] = v ?? false)),
                                    ],
                                  )),
                                  const SizedBox(height:8),
                                  TextButton(onPressed:()=>setState(()=>showLayers=false), child:const Text('Close')),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              }),
            ),
          ],
        ),
      ],
    );
  }
}

class _ZoneCircle extends StatelessWidget {
  final double size;
  final Color color;
  const _ZoneCircle({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    width:size,height:size,
    decoration:BoxDecoration(color: color,shape:BoxShape.circle),
  );
}

class _PinCircle extends StatelessWidget {
  final Color color;
  final String? label;
  final IconData? icon;
  const _PinCircle({required this.color,this.label,this.icon});
  @override
  Widget build(BuildContext context) => Column(
    children:[
      Container(
        width:35, height:35,
        decoration:BoxDecoration(color:color,borderRadius:BorderRadius.circular(18)),
        alignment:Alignment.center,
        child: Icon(icon??Icons.warning, color:Colors.white, size:20),
      ),
      if(label!=null)Text(label!,style:const TextStyle(fontSize:11)),
    ],
  );
}

class _LegendDot extends StatelessWidget {
  final Color color;
  const _LegendDot({required this.color});
  @override
  Widget build(BuildContext context) => Container(
    width:13, height:13, decoration:BoxDecoration(color:color, shape:BoxShape.circle),
  );
}

class _CitizenMapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black12
      ..strokeWidth = 1;
    for (double i = 0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double j = 0; j < size.height; j += 30) {
      canvas.drawLine(Offset(0, j), Offset(size.width, j), paint);
    }
  }
  @override bool shouldRepaint(_CitizenMapGridPainter old) => false;
}
