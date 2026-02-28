use <./libraries/gridfinity-rebuilt-openscad/src/core/bin.scad>
use <./libraries/gridfinity-rebuilt-openscad/src/core/gridfinity-rebuilt-utility.scad>

// I want a 1x1 box
gridx = 1;
gridy = 1;

show_screwdriver = false;

screwdriver_scale_factor = 1.05;
screwdriver_scale_vector = [screwdriver_scale_factor, screwdriver_scale_factor, screwdriver_scale_factor];
screwdriver_depth_into_box = 58;

module screwdriverMockup() {
	rotate([0,-90,0])
		translate([0,73,-62.5])
			import("models/StubbyMockup/LTT Store Stubby Screwdriver.stl");
}

module stubby_holder() {
	holder = new_bin(grid_size=[gridx,gridy],fromGridfinityUnits(3));
	difference() {
		bin_render(holder);
		translate([0,0,screwdriver_depth_into_box])
			scale(screwdriver_scale_vector)
				screwdriverMockup();
	}
}

if(show_screwdriver)
{
	translate([0,0,screwdriver_depth_into_box])
		screwdriverMockup();
}
stubby_holder();
