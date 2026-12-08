
dia=7;
radius=2;
bodyLength=100;
tipDia=2;
tipLength=10;
corners=3;

$fn=54;

//body
linear_extrude(bodyLength-radius) offset(radius) circle(d=dia-radius*2,$fn=corners);
roundCorner();
//tip
translate([0,0,bodyLength-radius]) hull(){
  roundCorner();
  translate([0,0,tipLength-tipDia/2]) sphere(d=tipDia);
}
  
module roundCorner(){
  hull() for (i=[0:(corners-1)])
    rotate(360/corners*i) translate([dia/2-radius,0]) sphere(radius);
}