// VELO V1 — preliminary tabletop robotic arm
// Units: mm. Concept geometry for review; not a validated manufacturing model.
$fn = 48;

// ---------- Main parameters ----------
base_x = 180; base_y = 160; base_t = 8;
tower_h = 112; tower_w = 55; tower_d = 48;
upper_len = 180; fore_len = 160;
link_w = 28; link_h = 18;
pivot_d = 28; pivot_len = 42;
gripper_palm_l = 42; gripper_palm_w = 70; gripper_palm_h = 18;
finger_l = 85; finger_w = 14; finger_h = 18; jaw_gap = 75;
shoulder_angle = 0;   // degrees; positive rotates arm downward in this view
elbow_angle = 25;     // degrees; preliminary bent pose for visualization

// Render assembled concept in a neutral, extended pose.
module rounded_link(length, width, height) {
    hull() {
        translate([0,0,0]) sphere(d=width);
        translate([length,0,0]) sphere(d=width);
    }
}
module pivot(x,y,z) {
    translate([x,y,z]) rotate([90,0,0]) cylinder(d=pivot_d,h=pivot_len,center=true);
    translate([x,y,z]) rotate([90,0,0]) cylinder(d=10,h=pivot_len+2,center=true);
}
module base_plate() {
    color("#555b66") translate([-base_x/2,-base_y/2,0])
        minkowski() { cube([base_x,base_y,base_t-4]); cylinder(r=4,h=2); }
    // Four mounting holes (visual through-holes)
    for (x=[-70,70], y=[-60,60])
        color("#333333") translate([x,y,-1]) cylinder(d=7,h=base_t+3);
}
module tower() {
    color("#8b929d") translate([-tower_w/2,-tower_d/2,base_t]) cube([tower_w,tower_d,tower_h]);
    color("#69717d") translate([-38,-30,base_t+tower_h-12]) cube([76,60,18]);
}
module servo_block(pos=[0,0,0], dims=[40,22,40]) {
    color("#252a33") translate(pos) cube(dims,center=true);
    color("#b6bec9") translate([pos[0],pos[1],pos[2]+dims[2]/2+2]) cylinder(d=18,h=4,center=true);
}
module arm_link(length) {
    color("#d5dbe3") rounded_link(length,link_w,link_h);
    // lightweight structural ribs
    color("#9da7b4") translate([length*0.25,0,-5]) cube([length*0.5,5,10],center=true);
}
module gripper() {
    // Palm centered at the distal forearm end. Fingers close along Y.
    color("#64748b") translate([0,0,0]) cube([gripper_palm_l,gripper_palm_w,gripper_palm_h],center=true);
    // Fixed and moving jaw rails shown symmetrically; linkage/actuator is conceptual.
    for (s=[-1,1]) {
        color("#d5dbe3") translate([gripper_palm_l/2+finger_l/2-5,s*(jaw_gap/2+finger_w/2),0])
            cube([finger_l,finger_w,finger_h],center=true);
        color("#303943") translate([gripper_palm_l/2+finger_l-8,s*(jaw_gap/2+finger_w/2),0])
            cube([12,finger_w+2,finger_h+2],center=true);
        color("#e3a64a") translate([gripper_palm_l/2+finger_l-8,s*(jaw_gap/2+finger_w/2),-finger_h/2-1.5])
            cube([18,finger_w+4,3],center=true);
    }
    color("#252a33") translate([-10,0,0]) cube([24,42,22],center=true);
}

// Base and upright support
base_plate();
tower();

// Nested joint transforms: changing shoulder_angle / elbow_angle demonstrates articulation.
shoulder_z = base_t + tower_h;
translate([0,0,shoulder_z]) rotate([0,shoulder_angle,0]) {
    servo_block([0,0,0],[48,34,42]);
    pivot(0,0,0);
    arm_link(upper_len);

    // Elbow assembly follows the upper arm.
    translate([upper_len,0,0]) rotate([0,elbow_angle,0]) {
        servo_block([0,0,0],[42,32,38]);
        pivot(0,0,0);
        arm_link(fore_len);

        // Forearm distal end and gripper follow elbow articulation.
        translate([fore_len,0,0]) {
            color("#252a33") translate([0,0,0]) cube([34,30,30],center=true);
            gripper();
        }
    }
}

// Labels are intentionally omitted from geometry; see accompanying design brief.
