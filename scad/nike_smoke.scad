
$fn=$preview ? 30 : 120;
part="all"; // [all, nose, test]
id_dia=7.5*25.4;
body_dia=8*25.4;
shear_pin=[2,3.2];
ppin=[6,12]; // [power pin dia, offset from centerline]
id_extra=0.2;
nose_max_height=200; 
thickness=5;

module __Customizer_Limit__ () {}  // Hide following 

if( !$preview || part != "all" ) 
  rendered();
else
  model();

//smoke_nose_shape();
//smoke_nose(body_dia=8*25.4, id_dia=7.5*25.4, thickness=5);

function nose_scale_factor(dia)=(dia/447.04);
function body_scale_factor(dia)=(dia/419.1);


module model(){
  smoke_nose(body_dia=8*25.4, id_dia=7.5*25.4, thickness=5);
}


module smoke_nose(body_dia=body_dia, id_dia=id_dia, thickness=5){
  sf=body_scale_factor(body_dia);
  translate([0,0,122.682*sf])
    smoke_nose_cone(dia=1.07*body_dia, thickness=thickness);
  smoke_lower_nose(body_dia=body_dia, id_dia=id_dia, thickness=thickness);
}

module smoke_lower_nose(body_dia=7.75*25.4, id_dia=7.5*25.4, thickness=5){
  sf=body_scale_factor(body_dia);
  echo(str("body scale_factor=",sf));
  difference(){
    union(){
      translate([0,0,122.682*sf]) difference(){
        cylinder(d=1.07*body_dia-thickness*2-id_extra, h=52.832*sf);
        translate([0,0,-1]) cylinder(d=1.07*body_dia-thickness*4, h=52.832*sf+2);
      }
      translate([0,0,103.63*sf]) cylinder(d=1.07*body_dia, h=19.05*sf);
      cylinder(d1=body_dia, d2=1.07*body_dia, h=103.632*sf);
      translate([0,0,-id_dia]) cylinder(d=id_dia, h=id_dia);
    }
    bay_dia=1.07*body_dia-thickness*5 < id_dia-thickness*2 ? 1.07*body_dia-thickness*5 : id_dia-thickness*2;
    
//    echo(str("ndia=",body_dia-thickness*5,", sdia=",id_dia-thickness*2, "bay_dia=",bay_dia));
    translate([0,0,-id_dia-0.1]) difference(){
      cylinder(d=bay_dia, h=id_dia+122.682*sf+1);
      translate([0,(bay_dia-thickness)/2,id_dia+122.682*sf-thickness/2+0.1]) hull(){
        cube([thickness,thickness,thickness],center=true);
        translate([0,thickness/2,-thickness]) 
          cube([thickness,0.1,thickness],center=true);
      }
      translate([0,(bay_dia-thickness)/2,thickness/2])
        hull(){
          translate([0,thickness/2,thickness]) 
            cube([thickness,0.1,thickness],center=true);
          cube([thickness,thickness,thickness],center=true);
        }
    }
    translate([0,0,122.682*sf+(52.832*sf)/2]){
      translate([(1.07*body_dia-thickness*2)/2,0,0.1]) 
        cube([thickness+id_extra,thickness+id_extra*2,52.832*sf],center=true);
      for(R=[0:90:360], Z=[0,-122.682*sf-(52.832*sf)/2-id_dia/2]) 
        rotate([0,0,45+R]) 
        translate([(1.07*body_dia-thickness*3)/2,0,Z])
          rotate([0,90,0]) 
            cylinder(d=shear_pin[1],h=thickness*10,center=true);
    }
    translate([ppin[1],-body_dia/2,51.435*sf]) rotate([90,0,0]) 
      cylinder(d=ppin[0], h=thickness*10,center=true);
    if($preview){
      translate([0,0,-id_dia-0.1]) cube([body_dia,body_dia,175.514]);
    }
  }
}

module smoke_nose_cone(dia=447.04, thickness=5){
  difference(){
    sf=nose_scale_factor(dia);
    union(){
      rotate_extrude() smoke_nose_shape(dia=dia, thickness=thickness);
      translate([(dia-thickness*2)/2,0,(52.832*sf)/2+0.1]) 
        cube([thickness,thickness,52.832*sf],center=true);
    }
    for(R=[0:90:360]) rotate([0,0,45+R]) 
      translate([(dia-thickness)/2,0,(52.832*sf)/2])
        rotate([0,90,0]) 
          cylinder(d=shear_pin[0],h=thickness*2,center=true);
    for(R=[0:120:360]) rotate([0,0,R]) 
      translate([thickness,0,0]) 
        cover_plate_grove(dia=dia, thickness=thickness);
    if($preview){
      sf=nose_scale_factor(dia);
      extra=(2586.482*sf);
      cube([dia,dia,extra]);
      %cylinder(d=4*25.4, h=6.5*25.4);
    }
  }
}
module cover_plate_grove(dia=447.04, thickness=5){
  sf=nose_scale_factor(dia);
  r=dia/2;
  l=sqrt((r/sin(10))*(r/sin(10)) - r*r);
  extra=(2586.482*sf-l);
  intersection(){
    rotate_extrude() smoke_nose_shape(dia=dia, thickness=thickness);
    translate([dia/2-thickness*2,0,extra])
      rotate([0,90,0]) 
        linear_extrude(thickness*4,center=true) 
        resize([146.05*sf,101.6*sf]) difference(){
          circle(d=101.6);
          offset(-0.5) circle(d=101.6);
          translate([0,-50.8]) square([101.6,101.6]);
        }
  }
}
module cover_plate(dia=447.04, thickness=5){
  sf=nose_scale_factor(dia);
  r=dia;
  l=sqrt((r/sin(10))*(r/sin(10)) - r*r);
  extra=(2586.482*sf-l);
  intersection(){
    rotate_extrude() smoke_nose_shape(dia=dia, thickness=thickness);
    translate([dia/2-thickness*2,0,extra])
      rotate([0,90,0]) 
        linear_extrude(thickness*4,center=true) 
        resize([146.05*sf,101.6*sf]) difference(){
          circle(d=101.6);
          translate([0,-50.8]) square([101.6,101.6]);
        }
  }
}

module smoke_nose_shape(dia=447.04, thickness=5){
  sf=nose_scale_factor(dia);
  echo(str("scale_factor=",sf));
  r=dia;
  l=sqrt((r/sin(10))*(r/sin(10)) - r*r);
//  extra=(2586.482*sf-l);
  extra=2.08*25.4*sf;
  
  echo( str("Main Cone Length=[", l/25.4, "], extra=",extra, ", other=", 2.08*25.4*sf) );
  cut=215.9*sf;
  difference(){
    polygon(points=[[0,0],[dia/2,0],[dia/2,extra],[25.4*sf,l-cut],[0,l-cut]]);
    translate([-thickness/2,-thickness/2,0])
    offset(-thickness/2) 
    polygon(points=[[0,0],[dia/2,0],[dia/2,extra],[25.4*sf,l-cut],[0,l-cut]]);
//    translate([0,l-cut,0]) square([dia/2,cut]);
  }
  translate([0,l-cut,0]) square([25.4/2*sf,25.4*sf]);
//  %translate([0,l-cut,0]) square([25.4,thickness]);
}