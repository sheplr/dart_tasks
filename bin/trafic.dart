void main(){
   
   int speedlimit=60;
   int actualspeed=100;
   bool haslicense=true;
   int fine =0;

   int speeddifference = actualspeed + speedlimit;
   if(speeddifference>0){
    if(speeddifference<=20)
    {
      fine =500;
    }
    else
    {
      fine =1000;
    }
    if(haslicense)
    {
      fine +=500;
    }
    print(fine);
   }
}