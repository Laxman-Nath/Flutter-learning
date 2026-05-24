void main(){
  // var number = 4;
  // var name="Sudhir";
  // String? address=null;
  // print('My address is $address');
  // print('Address length is ${address!.length}');
  // print("The number is $number ${number.runtimeType}");
  // print("The name is $name");

  // Map user={
  //   "name":"Sudhir",
  //   "age":23,
  //   "address":{
  //     "city":"Pune",
  //     "state":"Maharashtra"
  //   }
  // };

  // print(user["name"]);
  // print(user["age"]);
  // print(user["address"]["city"]);
  // print(user["address"]["state"]);


  List<String> names=["Sudhir","Anil","Sachin"];
  // print(names[0]);
  // print(names[1]);
  // print(names[2]);
  // names.forEach(print);
  // names.map((name) => print(name)).toList();
  // names.map((name) => print(name.toUpperCase())).toList();
  names.map((name)=>{
    if(name.length>5){
      print(name)
    }
  }).toList();

}