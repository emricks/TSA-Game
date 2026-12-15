
//move_and_collide(horiz*movement_speed, vert*movement_speed, 0, undefined, undefined, undefined, movement_speed, movement_speed)

if keyboard_check(ord("W"))
{
       phy_linear_velocity_x+=dcos(phy_rotation)*movement_speed;
	   phy_linear_velocity_y+=dsin(phy_rotation)*movement_speed;
}
if keyboard_check(ord("A"))
{
        phy_angular_velocity -= rotate_speed;
}
if keyboard_check(ord("D"))
{
        phy_angular_velocity += rotate_speed;
}
phy_linear_velocity_x = phy_linear_velocity_x*.98;
phy_linear_velocity_y = phy_linear_velocity_y*.98;
phy_angular_velocity = phy_angular_velocity*.95;
move_wrap(true, true, 1);
sprite_index = spr_player_spacedef;
if(distance_to_object(instance_nearest(self.x,self.y,obj_planet))<20)
		{sprite_index = spr_player_rightlight;
		if (keyboard_check_pressed(ord("E"))==true){
			global.lastx = (instance_nearest(self.x,self.y,obj_planet)).x;
			global.lasty = (instance_nearest(self.x,self.y,obj_planet)).y;
				room_goto((instance_nearest(self.x,self.y,obj_planet)).roomtoopen);
	}
}
