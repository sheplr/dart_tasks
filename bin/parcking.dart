void main(){
  int hours=2;
  bool isWeakend = true;
  int first3h =10;
  int after3cost =20;
  int cost = 0;

  if (hours>2){
    hours -=2;

    if(hours<=3){
      cost=hours*first3h;
    }
    else{
      cost =(after3cost*3)+((hours-3)*after3cost);
      
    }
  }
  if(isWeakend){
    cost +=50;
    print(cost);
  };
}