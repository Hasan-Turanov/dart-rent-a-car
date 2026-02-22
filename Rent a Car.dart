import 'dart:io';

class Masin{

  int no;
  String marka;
  String model;
  double gunlukQiymet;
  bool icarededir;

  Masin(this.no, this.marka, this.model, this.gunlukQiymet, this.icarededir);
  
  
  void melumatGoster(int nomre){

    print(
        "$nomre. Marka: $marka | Model: $model | Günlük qiymət: $gunlukQiymet Azn | İcarədəddir: ${icarededir ? "Bəli" : "Xeyir"}");

  }
}


void main()async{

  double balans = 1000;
  var Cls = Masin(1, "Mercedes", "cls", 150, false);
  var BMW = Masin(2, "BMW", "x5", 120, true);
  var Chevrolet = Masin(3, "Chevrolet", "Camaro", 180, false);
  var Toyota = Masin(4, "Toyota", "Corolla", 100, true);
  var Honda = Masin(5, "Honda", "Civic", 90, false);
  
  var list = <Masin>[];
  list.addAll([Cls, BMW, Chevrolet, Toyota, Honda]);
  
  while(true){
    print("----Menu----");
    print("1) Masinlari goster");
    print("2) Icareye gotur");
    print("3) Icareni qaytar");
    print("Seciminizi edin...");
    int secim = int.parse(stdin.readLineSync()!);
    
    if(secim==1){
      for(var i in list){
        await Future.delayed(Duration(seconds: 2));
        print("*"*30);
        i.melumatGoster(i.no);
      }
    }

    if(secim==2){
      print("Masini secin...");
      try{
        int secim2 = int.parse(stdin.readLineSync()!);
        if(list[secim2-1].icarededir==true) {
          print("Masin icarededir");

        }else{
          print("Nece gun elde etmek isterdiniz ?");
          int gun = int.parse(stdin.readLineSync()!);
          if(balans < gun*list[secim2-1].gunlukQiymet){
            print("Kifayet qeder Balansiniz yoxdur");
          }else{
            print("Odemeli oldugunuz mebleg: ${gun*list[secim2-1].gunlukQiymet}");
            print("1) Raziyam");
            print("2) Raziyam deyilem");
            int secim3 = int.parse(stdin.readLineSync()!);
            if(secim3==1){
              balans -= gun*list[secim2-1].gunlukQiymet;
              list[secim2-1].icarededir = true;
              for(var i = 0; i<6; i++){
                print("Icareye goturulur...");
                await Future.delayed(Duration(seconds: i));
                print("Faiz ${i*20}%");
              }
              print("Masina goturuldu");
            }else{
              print("Masin goturulmedi");
            }


          }
        }

      }catch(e){
        print("Seciminiz dogru deyil...");
        print("Error: $e");
      }

    }

    if(secim == 3){
      print("Masini secin...");
      try {
        int secim2 = int.parse(stdin.readLineSync()!);

        if (list[secim2 - 1].icarededir == false) {
          print("Masin icarede deyil");
        } else {
          list[secim2 - 1].icarededir = false;
          print("Masin geri qaytarildi");
        }
      }catch(e){
        print("Seciminiz dogru deyil...");
        print("Error: $e");
      }
    }
    
    
    
    
    
    
    
    
  }
  



  







}