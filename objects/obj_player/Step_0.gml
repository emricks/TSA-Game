var vert = keyboard_check(ord("S")) - keyboard_check(ord("W"));
var horiz = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var tilex = 32*round(self.x/32);
var tiley = 32*round(self.y/32);
move_and_collide(horiz*movement_speed, vert*movement_speed, [collision_tilemap], undefined, undefined, undefined, movement_speed, movement_speed)

if (horiz > 0) {sprite_index = spr_player_right; dir = 1;xcheck=8;ycheck=0;}
    else if (horiz < 0){ sprite_index = spr_player_left; dir = 3;xcheck=-8;ycheck=0;}
        else if (vert > 0){ sprite_index = spr_player_down; dir = 2;ycheck=8;xcheck=0;}
            else if (vert < 0){ sprite_index = spr_player_up; dir = 4;ycheck=-8;xcheck=0;}
               // else sprite_index = spr_player_idle;
if (tilemap_get_at_pixel(collision_tilemap, self.x+xcheck, self.y+ycheck)==5){
	if(string_pos("light", sprite_get_name(sprite_index))=0){
	sprite_index = asset_get_index(string_concat(sprite_get_name(sprite_index), "light"));
	}
	if(keyboard_check_pressed(ord("E"))==true){
	 sprite_index = spr_player_idle;
	 room_goto(rm_spacetemp);
	}
}
//I check whether it was 5 since that was the index of the test block that I used, the one that says free. Use this as an example for adding new stuff.