{
  services.skhd = {
    enable = true;
    skhdConfig = ''
      # focus window
      ctrl - h : yabai -m window --focus west
      ctrl - j : yabai -m window --focus south
      ctrl - k : yabai -m window --focus north
      ctrl - l : yabai -m window --focus east
      ctrl - a : yabai -m window --focus recent

      # focus monitor
      ctrl - 1 : yabai -m display --focus 1
      ctrl - 2 : yabai -m display --focus 2
      ctrl - 3 : yabai -m display --focus 3

      # swap window
      cmd + ctrl - h : yabai -m window --swap west
      cmd + ctrl - j : yabai -m window --swap south
      cmd + ctrl - k : yabai -m window --swap north
      cmd + ctrl - l : yabai -m window --swap east

      # move window
      shift + ctrl - h : yabai -m window --warp west
      shift + ctrl - j : yabai -m window --warp south
      shift + ctrl - k : yabai -m window --warp north
      shift + ctrl - l : yabai -m window --warp east

      # balance size of windows
      cmd + ctrl - r : yabai -m space --balance

      # rotate tree
      ctrl - w : yabai -m space --rotate 90

      # send window to monitor and follow focus
      cmd + ctrl - 1 : yabai -m window --display 1; yabai -m display --focus 1
      cmd + ctrl - 2 : yabai -m window --display 2; yabai -m display --focus 2
      cmd + ctrl - 3 : yabai -m window --display 3; yabai -m display --focus 3

      # toggle window fullscreen zoom
      ctrl - f : yabai -m window --toggle zoom-fullscreen

      # toggle window split type
      ctrl - e : yabai -m window --toggle split
    '';
  };
}
