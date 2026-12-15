if (instance_exists(obj_playerspace)){
	var cam = view_camera[0];
	var camw = camera_get_view_width(cam);
	var camh = camera_get_view_height(cam);
	var targetx = obj_playerspace.x - (camw * .5);
	var targety = obj_playerspace.y - (camh * .5);
	var targetx = clamp(targetx, 0, room_width - camw);
	var targety = clamp(targety, 0, room_height - camh);
	var curx = camera_get_view_x(cam);
	var cury = camera_get_view_y(cam);
	if(snapcamera = true){
	curx = targetx;
	cury = targety;
	snapcamera = false;
	}
	camera_set_view_pos(cam, lerp(curx, targetx, .15), lerp(cury, targety, .15));
}
