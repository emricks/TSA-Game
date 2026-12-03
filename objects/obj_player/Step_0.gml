var vert = keyboard_check(ord("S")) - keyboard_check(ord("W"));
var horiz = keyboard_check(ord("D")) - keyboard_check(ord("A"));

move_and_collide(horiz*movement_speed, vert*movement_speed, [collision_tilemap], undefined, undefined, undefined, movement_speed, movement_speed)

if (horiz > 0) sprite_index = spr_player_right;
    else if (horiz < 0) sprite_index = spr_player_left;
        else if (vert > 0) sprite_index = spr_player_down;
            else if (vert < 0) sprite_index = spr_player_up;
                else sprite_index = spr_player_idle;