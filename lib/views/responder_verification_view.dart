import 'package:flutter/material.dart';
import '../widgets/stepper_indicator.dart';
import '../widgets/responder_type_badge.dart';

class ResponderVerificationView extends StatefulWidget {
  const ResponderVerificationView({Key? key}) : super(key: key);
  @override
  State<ResponderVerificationView> createState() => _ResponderVerificationViewState();
}

class _ResponderVerificationViewState extends State<ResponderVerificationView> {
  int step = 1;
  bool busy = false;
  Map<String, dynamic> form = {
    'fullName': '',
    'phone': '',
    'otp': '',
    'idProof': null,
    'affiliation': '',
    'skillLevel': '',
    'responderTypes': <String>[],
    'area': '',
  };
  List<String> affiliations = ['CSR Employee','Volunteer','Public Applicant'];
  List<String> skillLevels = ['Basic','Intermediate','Advanced'];
  List<String> responderOptions = ['Food','Shelter','Water','Medical','Clothes'];

  void toggleResponderType(String t) {
    setState(() {
      if(form['responderTypes'].contains(t))
        form['responderTypes'].remove(t);
      else
        form['responderTypes'].add(t);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verification')), // optional in modal
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
            child: Column(
              children: [
                StepperIndicator(step: step),
                const SizedBox(height: 16),
                if (step == 1)
                  Form(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Full Name *'),
                      TextField(
                        decoration: const InputDecoration(hintText: 'Enter your full name'),
                        onChanged: (v) => form['fullName'] = v,
                      ),
                      const SizedBox(height: 12),
                      const Text('Phone Number *'),
                      TextField(
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(hintText: '+1 (555) 000-0000'),
                        onChanged: (v) => form['phone'] = v,
                      ),
                      const SizedBox(height: 12),
                      const Text('OTP Verification *'),
                      Row(children:[
                        Expanded(child: TextField(
                          maxLength:6,
                          decoration: const InputDecoration(hintText: 'Enter 6-digit OTP', counterText: ''),
                          onChanged: (v)=>form['otp']=v,
                        )),
                        TextButton(onPressed: () {}, child: const Text('Resend OTP')),
                      ]),
                      const SizedBox(height: 12),
                      const Text('ID Proof Upload *'),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300, width: 2, style: BorderStyle.solid),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(form['idProof']==null ? 'Click to upload ID proof' : 'File uploaded!', style: const TextStyle(color: Colors.grey)),
                      ),
                      const SizedBox(height: 19),
                      Row(children: [
                        if(step>1)
                          OutlinedButton(onPressed: ()=>setState(()=>step--), child: const Text('Back')),
                        const Spacer(),
                        ElevatedButton(onPressed: (){setState(()=>step=2);}, child: const Text('Continue')),
                      ]),
                    ],
                  )),
                if (step == 2)
                  Form(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Affiliation *'),
                      DropdownButton<String>(
                        isExpanded:true,
                        value: form['affiliation'].isEmpty ? null : form['affiliation'],
                        hint: const Text('Select your affiliation'),
                        items: affiliations.map((a)=>
                          DropdownMenuItem(value:a,child:Text(a)),
                        ).toList(),
                        onChanged: (v){setState(()=>form['affiliation']=v);},
                      ),
                      const SizedBox(height: 13),
                      const Text('Skill Level *'),
                      DropdownButton<String>(
                        isExpanded:true,
                        value: form['skillLevel'].isEmpty ? null : form['skillLevel'],
                        hint: const Text('Select your skill level'),
                        items: skillLevels.map((a)=>
                          DropdownMenuItem(value:a,child:Text(a)),
                        ).toList(),
                        onChanged: (v){setState(()=>form['skillLevel']=v);},
                      ),
                      const SizedBox(height: 13),
                      const Text('Reactor Type (all that apply)'),
                      Wrap(
                        children: [
                          for(final o in responderOptions)
                            GestureDetector(
                              onTap: ()=>toggleResponderType(o),
                              child: ResponderTypeBadge(label:o),
                            ),
                        ],
                      ),
                      const SizedBox(height: 19),
                      Row(children: [
                        OutlinedButton(onPressed: ()=>setState(()=>step=1), child: const Text('Back')),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: () => setState(()=>step=3),
                          child: const Text('Continue'),
                        ),
                      ]),
                    ],
                  )),
                if (step == 3)
                  Form(child:
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Operational Area *'),
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.shade50,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(children:[
                              Icon(Icons.place, color: Colors.blue, size:37),
                              const SizedBox(height: 7),
                              const Text('Select your operational area'),
                              TextButton(onPressed: () {}, child: const Text("Open Map Selector")),
                            ]),
                          )),
                        ),
                        const Text('Select the area where you can respond to emergencies', style:TextStyle(fontSize:12, color:Colors.grey)),
                        const SizedBox(height: 15),
                        if(busy)
                          Column(children:[
                            const SizedBox(height:10),
                            const CircularProgressIndicator(),
                            const SizedBox(height:12),
                            const Text('Submitting verification...'),
                          ])
                        else
                          Row(children: [
                            OutlinedButton(onPressed: () => setState(()=>step=2), child: const Text('Back')),
                            const Spacer(),
                            ElevatedButton(onPressed: (){
                              setState(()=>busy=true);
                              Future.delayed(const Duration(seconds:2),(){ setState(()=>busy=false); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Verification submitted!'))); });
                            }, child: const Text('Submit for Approval')),
                          ]),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
