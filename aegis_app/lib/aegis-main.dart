import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
void main()=>runApp(const AegisApp());
class AegisApp extends StatelessWidget{const AegisApp({super.key});@override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false,title:'AegisAI Guardian Eye',theme:ThemeData.dark(useMaterial3:true),home:const Home());}
class Home extends StatefulWidget{const Home({super.key});@override State<Home> createState()=>_HomeState();}
class _HomeState extends State<Home>{
 String status='Tap check backend'; final ctrl=TextEditingController(); String reply='Guardian Eye ready. Help daily life, empower by knowledge, hidden safeguard.';
 Future<void> health()async{try{final r=await http.get(Uri.parse('http://192.168.144.154:8000/health')).timeout(const Duration(seconds:5));setState(()=>status='Backend: ${r.body}');}catch(e){setState(()=>status='Backend offline: start uvicorn --host 0.0.0.0 --port 8000');}}
 Future<void> send()async{final msg=ctrl.text.trim();if(msg.isEmpty)return;setState(()=>reply='Thinking...');try{final r=await http.post(Uri.parse('http://192.168.144.154:8000/chat'),headers:{'Content-Type':'application/json'},body:jsonEncode({'message':msg})).timeout(const Duration(seconds:180));final d=jsonDecode(r.body);setState(()=>reply=d['reply']??r.body);}catch(e){setState(()=>reply='Saved idea: $msg\nBackend chat not connected yet, health check first.');}}
 @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('👁️ AegisAI Guardian Eye')),body:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('Help daily life.\nEmpower by knowledge.\nHidden safeguard.',style:TextStyle(fontSize:28,fontWeight:FontWeight.bold)),const SizedBox(height:20),
 Card(child:ListTile(leading:const Icon(Icons.shield),title:Text(status),subtitle:const Text('TruthAlert • CarGuardAI • QuitGuard • Daily companion'))),
 const SizedBox(height:12),ElevatedButton.icon(onPressed:health,icon:const Icon(Icons.favorite),label:const Text('Check backend health')),
 const SizedBox(height:20),Expanded(child:SingleChildScrollView(child:Text(reply,style:const TextStyle(fontSize:18)))),
 Row(children:[Expanded(child:TextField(controller:ctrl,decoration:const InputDecoration(hintText:'Ask AegisAI...',border:OutlineInputBorder()))),const SizedBox(width:8),FilledButton(onPressed:send,child:const Text('Send'))])
 ])));}
