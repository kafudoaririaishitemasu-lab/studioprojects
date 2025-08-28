void main()async{
  print('Ayush');
  await display();
  print('Amit');
}

  Future<void>display()async{
    Future.delayed(Duration(seconds: 5),()=>print('ritik'));
  }


