function reset_view()
  speed_notice=0
  px,py=12.5,37.5
  facing=0
  phase=0
  fall=0
  hatch=0
  lid=0
  lift=0
  light_frame=nil
  queued=nil
  horizon=77
  glance=0
  if entered then build() end
  entered=false
  home=false
  ending_frame=0
  ripple=0
  candle_tick=0
  start_intro()
  changed=true
end

function new_journey(hard)
  hard_mode=hard
  menuitem(1,hard and "exit hard mode" or "restart journey",function()
    new_journey(false)
  end)
  reset_view()
end

function ending_choices()
  -- A bright crest and a softer trailing ring behind the lettering.
  for r=ripple,1,-54 do
    if r>68 then fillp(0xa5a5.8) end
    circ(64,64,r,10)
    if r>4 then
      fillp(r>60 and 0x7bde.8 or 0xa5a5.8)
      circ(64,64,r-4,10)
    end
    fillp()
  end
  print(chr(142).." restart",40,51,1)
  print(chr(151).." hard mode",40,65,1)
  print("(no checkpoints)",32,72,5)
end

function toggle_speed()
  floor_period=floor_period==60 and 30 or 60
  speed_notice=30
  changed=true
end

function speed_icon()
  local spread=floor_period==30 and 3 or 0
  for x=62-spread,62+spread,6 do
    for y=-3,3 do
      local tip=x+4-abs(y)
      rectfill(x-1,6+y,tip+1,8+y,0)
    end
    for y=-3,3 do
      line(x,7+y,x+4-abs(y),7+y,10)
    end
  end
end

function _init()
  fade_frames=180
  title_frame=fade_frames+30
  title_end=title_frame+180
  choice_frame=title_end+32
  floor_period=30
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
    ripple+=1
    if ripple==96 then ripple-=54 end
    changed=true
    if pressed or x_pressed then new_journey(x_pressed) end
    return
  end
  if pressed and not home and fall==0 and hatch==0 and station<#path then toggle_speed() end
  -- Keep streaming through the fall and the fade to black.
  play_audio()
  if hatch>0 then
    travel_hatch()
    return
  end
  if fall>0 then
    fall+=1
    -- Hold black through the third laugh and its echo.
    if fall>45 then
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
  if candles_in_view and ending_frame<fade_frames then
    candle_tick=(candle_tick+1)%5
    if candle_tick==0 then
      flicker_candles()
      changed=true
    end
  end
  if home then
    ending_frame+=1
    if ending_frame<=fade_frames then
      horizon=ending_horizon+(245-ending_horizon)*(ending_frame/title_frame)
      changed=true
    elseif ending_frame==title_frame or ending_frame>=title_end then
      changed=true
    end
    return
  end
  if entered and station<#path then
    -- Count every cycle in 60 units so toggling never erases progress.
    if floor_clock>=60 then
      floor_clock-=60
      advance_floor()
    end
    floor_clock+=60/floor_period
  end
  move_player()
  if entered and fall==0 then
    look_down()
    if phase==0 and not hard_mode and station<#path then
      if lid==0 and px==14.5 and py==37.5 and facing==0.25 and btn(5) then
        lid=1
        glance=36
        changed=true
      elseif lid==27 and px==15.5 and py==37.5 then
        hatch=1
        queued=nil
        speed_notice=0
      end
    end
    if station==#path then lid=0 end
  end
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
    elseif hatch>=11 and hatch<33 then
      draw_hatch()
    elseif ending_frame>=fade_frames then
      cls(7)
      -- Fade through white, one step of the 4x4 pattern per frame.
      if ending_frame>=title_end+16 then
        ending_choices()
        if ending_frame<choice_frame then
          fade_to_white((choice_frame-ending_frame)/16)
        end
      elseif ending_frame>=title_frame then
        ending_title()
        if ending_frame>title_end then
          fade_to_white((ending_frame-title_end)/16)
        end
      end
    else
      view()
      if hatch>=33 and hatch<40 then
        local edge=63-(hatch-33)*10
        rectfill(0,0,127,edge,0)
        rectfill(0,127-edge,127,127,0)
        rectfill(0,0,edge,127,0)
        rectfill(127-edge,0,127,127,0)
      end
      if speed_notice>0 and fall==0 then speed_icon() end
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
