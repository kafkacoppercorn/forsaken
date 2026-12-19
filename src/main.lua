function reset_view()
  px,py=12.5,37.5
  facing=0
  phase=0
  queued=nil
  look=0
  hint=nil
  horizon=77
  if entered then build() end
  entered=false
  home=false
  ending_frame=0
  candle_tick=0
  start_intro()
  changed=true
end

function toggle_floor()
  timed_floor=not timed_floor
  floor_clock=0
  menuitem(1,timed_floor and "floor: timed" or "floor: steps",toggle_floor)
end

function _init()
  fade_frames=180
  toggle_floor()
  load_voices()
  held={}
  build()
  stone()
  make_mist()
  reset_view()
end

function _update()
  if btnp(4) then
    reset_view()
    return
  end
  if voice_pos<voice_end then speak() end
  if candles_in_view and ending_frame<fade_frames then
    candle_tick=(candle_tick+1)%5
    if candle_tick==0 then
      flicker_candles()
      changed=true
    end
  end
  if home then
    if ending_frame<210 then
      ending_frame+=1
      horizon=ending_horizon+(245-ending_horizon)*(ending_frame/210)
      if ending_frame<=fade_frames then changed=true end
    end
    return
  end
  if timed_floor and entered then
    if floor_clock==0 and floor_tick==0 then advance_floor() end
    floor_clock=(floor_clock+1)%45
  end
  move_player()
  -- face the altar on the final landing
  if phase==0 and py<=5.5 and abs(px-12.5)<=1 and facing==0 then
    home=true
    ending_horizon=horizon
    start_ending()
    hint=0
    changed=true
  else
    update_look()
  end
  -- show once per walk, just beyond the tunnel mouth
  if hint==nil and py<=29.5 then
    hint=120
  elseif hint and hint>0 then
    hint-=1
    if hint==0 then changed=true end
  end
end

function _draw()
  if changed then
    if ending_frame>=fade_frames then
      cls(7)
    else
      view()
      if ending_frame>0 then fade_to_white(ending_frame/fade_frames) end
    end
    if hint and hint>0 then
      rectfill(52,114,75,124,0)
      print("❎ ⬆️",54,117,10)
    end
    changed=false
  end
end
