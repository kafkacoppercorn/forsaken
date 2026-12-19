function reset_view()
  px,py=12.5,36.5
  facing=0
  phase=0
  queued=nil
  look=0
  hint=nil
  horizon=77
  if entered then build() end
  entered=false
  home=false
  candle_tick=0
  start_intro()
  changed=true
end

function _init()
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
  if candles_in_view then
    candle_tick=(candle_tick+1)%5
    if candle_tick==0 then
      flicker_candles()
      changed=true
    end
  end
  if home then
    update_look()
    return
  end
  move_player()
  -- face the altar on the final landing
  if phase==0 and py<=5.5 and abs(px-12.5)<=1 and facing==0 then
    home=true
    look=1
    start_ending()
    hint=0
    changed=true
  end
  update_look()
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
    view()
    if hint and hint>0 then
      rectfill(52,114,75,124,0)
      print("❎ ⬆️",54,117,10)
    end
    changed=false
  end
end
