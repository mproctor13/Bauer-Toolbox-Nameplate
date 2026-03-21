
$fn=$preview ? 30 : 90;
id_extra=0.2;

tube_od=38.5;
//tube_od=54.5;
tube_id=34.9;
units=5;
outside=4;
extra=15;

hex_nut=5.6;
nut_height=2.25;
model();

module model(){

  for(X=[-1,1], Y=[-(units/2-1):1:(units/2-1)]){

    translate([45*X,0,32]) rotate([0,90,0]){
        color("white") rocket_mount();
        rocket_mount_outer();
    }

    translate([45*X,0,0]) center_lid_plate2(angle=X);
    translate([45*X,(tube_od+extra/2)*Y,tube_od+6]){
      top_support_outer();
      color("white") top_support_inner();
      translate([0,0,28]) rotate([180,0,0]) thumb_nut();
    }
  }
}

module thumb_nut(width=12){
  difference(){
    union(){
      translate([0,0,2]) cylinder(d=width, h=12);
      hull(){
        for(X=[-1,1], Y=[-1,1]){
          translate([(width/2-1)*X,width*Y,8])
            cylinder(d1=2, d2=0, h=2);
          translate([(width/2-1)*X,width*Y,0])
            cylinder(d1=0, d2=2, h=2);
        }
      }
    }
    translate([0,0,1.01]) cylinder(d=4, h=15);
  }
}

module top_support_inner(width=10){
  difference(){
    cube([width,tube_od,tube_od/2+5],center=true);
    cylinder(d=width-4, h=tube_od/2+5.1, center=true);
    for(Y=[-1,1]) 
      translate([0,(tube_od+extra/2)/2*Y,-tube_od/4-3])
        rotate([0,90,0]) 
          cylinder(d=tube_od, h=width+1, center=true);
  }
}

module top_support_outer(width=10){
  difference(){
    union(){
//      cube([width,tube_od,tube_od/2+5],center=true);
      hull() for(X=[-1,1], Y=[-1,1])
      translate([(width+outside-4)/2*X,(tube_od+outside-4)/2*Y,outside/2]){
        translate([0,0,-1])
          cylinder(d=4,h=tube_od/2, center=true);
        translate([0,0,tube_od/4+2])
          cylinder(d1=4, d2=2, h=2, center=true);
      }
    }
    cube([width,tube_od,tube_od/2+5.5],center=true);
    for(Y=[-1,1]) 
      translate([0,(tube_od+extra/2)/2*Y,-tube_od/4-3])
        rotate([0,90,0]) 
        cylinder(d=tube_od+4, h=width+1+outside*2, center=true);
    
    translate([0,0,outside]) cylinder(d=3.3, h=tube_od, center=true);
  }
  translate([0,0,outside/4])
    difference(){
      cylinder(d=width-4-id_extra, h=tube_od/2+5+outside/2, center=true);
      cylinder(d=3.3, h=tube_od, center=true);
    }
}

module center_lid_plate2(width=14, cubes=4.5,angle=1){
  div=2.5+id_extra;
  difference(){
    union(){
      lid_plate(width=width, cubes=cubes);
      for(Y=[-90,-70,70, 90])
      translate([0,Y,0]) {
        hull(){
          rotate([0,90,0]) cylinder(d=10,h=width,center=true);
//          translate([10,0,0]) cylinder(d=10,h=width,center=true);
        translate([-width*angle,0,-15]) 
        rotate([0,60*angle,0]) translate([0,0,5]) cylinder(d=10,h=22);
        }
      }
    }
    translate([0,7,-4.5]) cube([width+1,110,10],center=true);
    translate([0,0,-4.5-5]) cube([div,cubes*50+1,20],center=true);
    
    for(Y=[-90,-70,70, 90])
      translate([-width*angle,Y,-15]) rotate([0,60*angle,0]){
        cylinder(d=3.4,h=30);
        translate([0,0,5]) cylinder(d=4,h=8);
      }
    
    translate([0,-(tube_od+extra/2)*(((units-2)*0.5)),-10])
      for(U=[0:1:units-1])
        translate([0,(tube_od+extra/2)*U,10])
          cylinder(d=4,h=10);
  }
  
//  %translate([-width,70,-15]) rotate([0,60,0]) cylinder(d=3.4,h=100);
  
  
}

module center_lid_plate(width=14, cubes=4.5){
  difference(){
    lid_plate(width=width, cubes=cubes);
    translate([0,7,-4.5]) cube([width+1,110,10],center=true);
  }
}

module lid_plate(width=14, cubes=4.5){
  div=2.5+id_extra;
  difference(){
    cube([width,cubes*50,10],center=true);

    for(U=[-(floor(cubes/2)+0.5):1:floor(cubes/2)]){
      translate([0,U*(50+div),-4.5]) 
        cube([width+1,div,10],center=true);
    }
    translate([0,-(tube_od+extra/2)*(((units-2)*0.5)),-10])
      for(U=[0:1:units-1])
        translate([0,(tube_od+extra/2)*U,0]){
          cylinder(d=4,h=20);
//          translate([0,0,7]) fhex(hex_nut,nut_height*2);
        }
      
  }
//  intersection(){
//  translate([0,-(tube_od+extra/2)*(((units-2)*0.5)),-10])
//    for(U=[0:1:units-1])
//      translate([0,(tube_od+extra/2)*U,9.25])
//        cylinder(d=3.6,h=0.4);
//    cube([width,cubes*50,10],center=true);
//  }
}

module lid_plate1(width=14, cubes=4.5, extra=15, units=8){
  div=2.5+id_extra;
  difference(){
    cube([width,cubes*50,10],center=true);

    for(U=[-(floor(cubes/2)+0.5):1:floor(cubes/2)]){
      translate([0,U*(50.5+div/2),-4.5]) 
        cube([width+1,div,10],center=true);
    }
    translate([0,-(tube_od+extra/2)*(((units-2)*0.5)),-10])
      for(U=[0:1:units-1])
        translate([0,(tube_od+extra/2)*U,0]){
          cylinder(d=3.3,h=20);
          translate([0,0,7]) fhex(hex_nut,nut_height*2);
        }
      
  }
  intersection(){
  translate([0,-(tube_od+extra/2)*(((units-2)*0.5)),-10])
    for(U=[0:1:units-1])
      translate([0,(tube_od+extra/2)*U,9.25])
        cylinder(d=3.6,h=0.4);
    cube([width,cubes*50,10],center=true);
  }
}

module rocket_mount_outer(width=10, extra=15){
  assert(units > 1, "units must be greater then 1");
  difference(){
    hull() for(Y=[-1,1], Z=[-1,1])
      translate([0.1,(((tube_od+extra/2)*units)/2)*Y,(width+outside-4)/2*Z])
      rotate([0,90,0]) cylinder(d=4,h=(tube_od+extra)/2);
    translate([0,-(tube_od+extra/2)*(0.5+((units-2)*0.5)),0])
      for(U=[0:1:units-1]) translate([0,(tube_od+extra/2)*U,0]){
        cylinder(d=tube_od+4, h=width+outside*2+1, center=true);
        translate([tube_od/2,0,0]) 
          rotate([0,90,0]) cylinder(d=3.3,h=10);
      }
    translate([(tube_od+extra)/4-outside,0,0])
      cube([(tube_od+extra)/2,(tube_od+extra/2)*units+id_extra,width+id_extra],center=true);
  }
}

module rocket_mount(width=10, extra=15){
  assert(units > 1, "units must be greater then 1");
  difference(){
    translate([(tube_od+extra)/4,0,0])
      cube([(tube_od+extra)/2,(tube_od+extra/2)*units,width],center=true);
    translate([0,-(tube_od+extra/2)*(0.5+((units-2)*0.5)),0])
      for(U=[0:1:units-1]) translate([0,(tube_od+extra/2)*U,0]){
        cylinder(d=tube_od, h=width+1, center=true);
        translate([tube_od/2,0,0]) rotate([0,90,0]){
          cylinder(d=3.3,h=10);
          cylinder(d=8,h=8,center=true);
        }
      }
    if( units % 2 == 0 ){
      for(h=[-floor((units-1)/2):1:floor((units-1)/2)])
        translate([-1,h*(tube_od+extra/2),0]) 
          rotate([0,90,0]){
            cylinder(d=3,h=tube_od*2);
            translate([0,0,(tube_od+extra)/2]) 
              cylinder(d=8,h=4,center=true);
            translate([0,0,nut_height/2+0.999]) 
              fhex(hex_nut,nut_height);
          }
    }
    else{
      for(h=[-floor((units-1)/2)+0.5:1:floor((units-1)/2)]){
        translate([-1,h*(tube_od+extra/2),0]) 
          rotate([0,90,0]){
            cylinder(d=3.2,h=tube_od*2);
            translate([0,0,(tube_od+extra)/2]) 
              cylinder(d=8,h=4,center=true);
            translate([0,0,nut_height/2+0.999]) 
              fhex(hex_nut,nut_height);
          }
//        echo(h);
      }
    }
  }
}

module end_mount(width=20, insert_depth=15){
  difference(){
    translate([0,0,insert_depth-width])
      hull() for(X=[-1,1], Y=[-1,1]) 
        translate([(tube_od+5)/2*X, (tube_od+5)/2*Y, 0]) 
          cylinder(d=5,h=width);
    difference(){
      hull(){
        cylinder(d=tube_od+id_extra, h=insert_depth+1);
        translate([0,tube_od/2+5,0]) cylinder(d=tube_od+id_extra, h=insert_depth+1);
      }
      translate([0,0,-0.1]) cylinder(d=tube_id+id_extra, h=insert_depth+2);
    }
    for(Z=[0,120,240]) rotate([0,0,Z]) translate([10,0,0.1]){
      cylinder(d=8,h=insert_depth);
      translate([0,0,-width])
        cylinder(d=3.3, h=width+2);
    }
  }
}

module fhex(wid,height){
  hull(){
    cube([wid/1.7,wid,height],center=true);
    rotate([0,0,120]) cube([wid/1.7,wid,height], center=true);
    rotate([0,0,240]) cube([wid/1.7,wid,height], center=true);
  }
}

