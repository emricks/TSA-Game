var winw = window_get_width();
var winh = window_get_height();
if (winw > 0 && winh > 0 && !window_get_fullscreen()) {
    var cam = view_camera[0];
    var aspect = camera_get_view_width(cam) / camera_get_view_height(cam);
    var targeth = round(winw / aspect);
    //if (mouse_check_button(mb_left) && abs(winh - targeth) > 2) {
      //  window_set_size(winw, targeth);
    //    winh = targeth;
  //  }
}
if (winw > 0 && winh > 0) {
    var cam = view_camera[0];
    var aspect = camera_get_view_width(cam) / camera_get_view_height(cam);
    var surfw = winw;
    var surfh = round(winw / aspect);
    if (surfh > winh) {
        surfh = winh;
        surfw = round(winh * aspect);
    }
    if (surface_get_width(application_surface) != surfw || surface_get_height(application_surface) != surfh) {
        surface_resize(application_surface, surfw, surfh);
    }
}