import 'package:flutter/material.dart';

class _Msg {
  final String text;
  final bool ai;
  final List<String>? options;
  _Msg(this.text, {this.ai=true, this.options});
}

class CitizenSOSChatView extends StatefulWidget {
  const CitizenSOSChatView({Key? key}) : super(key: key);
  @override
  State<CitizenSOSChatView> createState() => _CitizenSOSChatViewState();
}

class _CitizenSOSChatViewState extends State<CitizenSOSChatView> {
  List<_Msg> history = [
    _Msg("I'm here to help you. Please stay calm. What do you need assistance with?",options:['Food','Shelter','Water','Medical Aid','Clothes']),
  ];
  int step = 0; // 0=need,1=location,2=photo,3=submitting,4=done
  String? selectedNeed;
  String input = '';
  bool photoUploaded = false;
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void handleNeedSelect(String n) {
    if (!mounted) return;
    setState((){
      history.add(_Msg(n,ai:false));
      selectedNeed=n;
      step=1;
      Future.delayed(const Duration(milliseconds:650),(){
        if (!mounted) return;
        setState(() => history.add(_Msg("Understood. You need ${n.toLowerCase()}. Can you confirm your current location?")));
        Future.delayed(const Duration(milliseconds:1300),(){
          if (!mounted) return;
          setState((){
            history.add(_Msg("Location verified: 123 Main St, Riverside District. For faster assistance, please upload a photo or video of your current situation.",options:['Upload Photo','Skip']));
            step=2;
          });
        });
      });
    });
  }
  void handlePhotoUpload() {
    if (!mounted) return;
    setState((){
      photoUploaded=true;
      history.add(_Msg('📷 Photo uploaded',ai:false));
      step=3;
    });
    Future.delayed(const Duration(milliseconds:850),(){
      if (!mounted) return;
      setState(() => history.add(_Msg('Thank you. Analyzing your situation...')));
      Future.delayed(const Duration(milliseconds:1800),(){
        if (!mounted) return;
        setState((){
          history.add(_Msg('✓ Request verified and submitted. Matching you with nearby reactors...'));
          step=4;
        });
      });
    });
  }
  void handleSkipPhoto() {
    if (!mounted) return;
    setState((){
      history.add(_Msg('Skip photo',ai:false));
      step=3;
    });
    Future.delayed(const Duration(milliseconds:900),(){
      if (!mounted) return;
      setState(() => history.add(_Msg('Understood. Submitting your request...')));
      Future.delayed(const Duration(milliseconds:1600),(){
        if (!mounted) return;
        setState((){
          history.add(_Msg('✓ Request submitted. Matching you with nearby reactors...'));
          step=4;
        });
      });
    });
  }
  void sendUserInput() {
    if(input.trim().isEmpty) return;
    if (!mounted) return;
    setState((){
      history.add(_Msg(input,ai:false));
      input='';
      _controller.clear();
    });
    Future.delayed(const Duration(milliseconds:850), () {
      if (!mounted) return;
      setState(() => history.add(_Msg('Thank you for the information. A reactor will contact you shortly.')));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children:[
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Colors.red, Colors.deepOrange]),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(22), bottomRight: Radius.circular(22)),
              ),
              padding: const EdgeInsets.fromLTRB(10,22,10,11),
              child: Row(children:[
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const Icon(Icons.warning_amber,color:Colors.white),
                const SizedBox(width:7),
                const Text('AI Emergency Support',style:TextStyle(color:Colors.white,fontWeight:FontWeight.bold,fontSize:17)),
                const Spacer(),
                const Icon(Icons.online_prediction,color:Colors.green,size:16)
              ]),
            ),
            Container(
              color: Colors.red.shade100,
              padding: const EdgeInsets.all(8),
              child: Row(children:[
                const Icon(Icons.warning,color:Colors.red,size:16),
                const SizedBox(width:5),
                Expanded(
                  child: Text('Emergency Mode Active — Your location is being shared with reactors', 
                    style:const TextStyle(color:Colors.red,fontSize:12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ]),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical:18, horizontal:8),
                itemCount: history.length,
                itemBuilder: (ctx,i) {
                  final m = history[i];
                  return m.ai ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      CircleAvatar(backgroundColor:Colors.blue,child:const Icon(Icons.warning,color:Colors.white)),
                      const SizedBox(width:7),
                      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                        Container(
                          decoration: BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),
                          padding: const EdgeInsets.all(12), margin: const EdgeInsets.only(bottom:1),
                          child: Text(m.text, style:const TextStyle(fontSize:13)),
                        ),
                        if(m.options!=null)Wrap(spacing:7,children:[for(final o in m.options!) ElevatedButton(
                          style:ElevatedButton.styleFrom(backgroundColor:Colors.blue),onPressed:(){
                            if(step==0) handleNeedSelect(o); else if(step==2){if(o=='Upload Photo'){handlePhotoUpload();}else{handleSkipPhoto();}}
                          },child:Text(o))])
                      ]))
                    ]) :
                  Row(
                    mainAxisAlignment:MainAxisAlignment.end,
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children:[
                      Expanded(child:Container()),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children:[
                          Container(
                            decoration: BoxDecoration(color:Colors.blue,borderRadius:BorderRadius.circular(18)),
                            padding: const EdgeInsets.all(12),margin: const EdgeInsets.only(bottom:1),
                            child: Text(m.text, style:const TextStyle(color:Colors.white,fontSize:13)),
                          ),
                        ],
                      )
                    ]);
                },
              ),
            ),
            // Input
            if(step<4)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.only(left:8,right:8,bottom:8,top:6),
              child: Row(children:[
                IconButton(icon:const Icon(Icons.camera_alt), onPressed:(){},color:Colors.grey),
                IconButton(icon:const Icon(Icons.image), onPressed:(){},color:Colors.grey),
                Expanded(child:TextField(
                  decoration:const InputDecoration(
                    hintText: 'Type a message...'
                  ),
                  onChanged:(v)=>setState(()=>input=v),
                  controller:_controller,
                  onSubmitted: (_)=>sendUserInput(),
                )),
                IconButton(icon:const Icon(Icons.mic), onPressed:(){},color:Colors.grey),
                FloatingActionButton(heroTag: "sos_send",backgroundColor:Colors.blue,mini:true,onPressed:sendUserInput,child:const Icon(Icons.send)),
              ]),
            ),
            if(step==4)
            Container(
              color:Colors.green.shade50, padding:const EdgeInsets.all(15),
              child:Row(children:[const Icon(Icons.verified,color:Colors.green),const SizedBox(width:13),const Text('Your SOS request has been sent! Reactors will contact you soon.',style:TextStyle(color:Colors.green,fontWeight:FontWeight.bold)),]),
            )
          ],
        ),
      ),
    );
  }
}
