function reset_view()
  speed_notice=0
  px,py=12.5,37.5
  facing=0
  phase=0
  fall=0
  light_frame=nil
  queued=nil
  horizon=77
  glance=0
  if entered then build() end
  entered=false
  home=false
  ending_frame=0
  candle_tick=0
  start_intro()
  changed=true
end

function new_journey(hard)
  hard_mode=hard
  menuitem(2,hard and "exit hard mode" or "restart journey",function()
    new_journey(false)
  end)
  reset_view()
end

function ending_choices()
  -- Echo the gold glint on the white screen.
  line(60,37,68,37,9)
  line(64,31,64,43,9)
  pset(64,37,10)
  print(chr(142).." restart",40,55,1)
  print(chr(151).." hard mode",40,69,1)
  print("no checkpoints",36,81,5)
end

function toggle_floor()
  timed_floor=not timed_floor
  floor_clock=0
  menuitem(1,timed_floor and "floor: timed" or "floor: steps",toggle_floor)
end

function toggle_speed()
  if not timed_floor then toggle_floor() end
  floor_period=floor_period==60 and 30 or 60
  -- Give the player a full interval before the next change.
  floor_clock=1
  speed_notice=30
  changed=true
end

function _init()
  fade_frames=180
  choice_frame=fade_frames+30
  floor_period=30
  toggle_floor()
  load_voices()
  held={}
  build()
  local seed=rnd(32767)
  stone()
  srand(seed)
  make_mist()
  new_journey(false)
end

function _update()
  -- C and Z share one button. Ignore automatic repeats while held.
  local pressed=btn(4) and not held[4]
  local x_pressed=btn(5) and not held[5]
  held[4],held[5]=btn(4),btn(5)
  if speed_notice>0 then
    speed_notice-=1
    if speed_notice==0 then changed=true end
  end
  if home and ending_frame>=choice_frame then
    if pressed or x_pressed then new_journey(x_pressed) end
    return
  end
  if pressed and not home and fall==0 and station<#path then toggle_speed() end
  if fall>0 then
    fall+=1
    if fall>30 then
      if hard_mode then
        reset_view()
        return
      end
      local start=path[station]
      px,py=start[1]+0.5,start[2]+0.5
      local addr=column[start[1]]+start[2]
      poke(addr,grade[addr])
      crossing()
      phase,fall,horizon=0,0,77
      glance=0
      queued=nil
      pause_step=true
      facing=checkpoint_facing
      music(3,380)
      changed=true
    elseif fall<=18 then
      px+=mx/8
      py+=my/8
      if fall==8 then mx,my=0,0 end
      horizon-=max(0,fall-4)
      changed=true
    end
    return
  end
  play_audio()
  if candles_in_view and ending_frame<fade_frames then
    candle_tick=(candle_tick+1)%5
    if candle_tick==0 then
      flicker_candles()
      changed=true
    end
  end
  if home then
    ending_frame+=1
    horizon=ending_horizon+(245-ending_horizon)*(ending_frame/choice_frame)
    if ending_frame<=fade_frames or ending_frame==choice_frame then changed=true end
    return
  end
  if timed_floor and entered and station<#path then
    if floor_clock==0 and floor_tick==0 then advance_floor() end
    floor_clock=(floor_clock+1)%floor_period
  end
  move_player()
  if entered and fall==0 then look_down() end
  if entered and phase==0 and not light_frame then light_frame=0 end
  if light_frame and light_frame<72 then
    light_frame+=1
    changed=true
  end
  -- face the altar on the final landing
  if station==#path and phase==0 and py<=5.5 and abs(px-12.5)<=1 and facing==0 then
    home=true
    ending_horizon=horizon
    start_ending()
    changed=true
  end
end

function _draw()
  if changed then
    if fall>=18 then
      cls(0)
    elseif ending_frame>=fade_frames then
      cls(7)
      if ending_frame>=choice_frame then ending_choices() end
    else
      view()
      if speed_notice>0 and fall==0 then
        rectfill(43,3,84,11,0)
        print("floor: "..(floor_period/30).."s",46,5,10)
      end
      if fall>10 then
        fillp((mist[19-fall]&0xffff)|0x0.8)
        rectfill(0,0,127,127,0)
        fillp()
      end
      if ending_frame>0 then fade_to_white(ending_frame/fade_frames) end
    end
    changed=false
  end
end
