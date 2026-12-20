function begin_move(key)
  local vx,vy,turn=0,0,0
  if key<2 then
    turn=key==0 and -0.25 or 0.25
    frames=9
  else
    local step=key==2 and 1 or -1
    vx=-sin(facing)*step
    vy=-cos(facing)*step
    -- beyond the threshold, the receding arcade is only a view
    if entered and py+vy>=30 and abs(px+vx-12.5)<4.5 then return end
    local tile=peek(column[flr(px+vx)]+flr(py+vy))
    if tile>=64 then
      fall=1
      music(-1,350)
    elseif tile>=16 then
      return
    end
    -- fade only on a committed step through the portal.
    -- the outer galleries also extend south of row 30.
    if not entered and py>=30 and py+vy<30 then
      music(-1,95)
    end
    frames=8
  end
  fromx,fromy,froma=px,py,facing
  mx,my,ma=vx,vy,turn
  phase=1
end

function move_player()
  -- buffer one fresh tap, never a key repeat
  local first=entered and 0 or 2
  for i=first,3 do
    if btn(i) and not held[i] then queued=i end
    held[i]=btn(i)
  end
  if floor_tick>0 then
    move_floor()
    if not timed_floor and phase==0 then return end
  end
  if pause_step then
    if not held[2] and not held[3] then pause_step=false end
    if queued and queued>=2 then queued=nil end
  end
  if phase==0 then
    local key=queued
    queued=nil
    if not key then
      for i=first,3 do
        if held[i] then key=i break end
      end
    end
    if key and (key<2 or not pause_step) then begin_move(key) end
  end
  if phase>0 then
    local t=phase/frames
    -- ease turns, keep walking speed steady across tiles
    px,py=fromx+mx*t,fromy+my*t
    if not entered and py<30 then
      entered=true
      follow_the_light()
      music(3,380)
      close_entrance()
    end
    facing=(froma+ma*t*t*(3-2*t))%1
    changed=true
    phase=phase==frames and 0 or phase+1
    if phase==0 and entered and fall==0 then
      if ma==0 and reach_light() then
        pause_step=true
        queued=nil
      elseif not timed_floor and station<#path and floor_tick==0 then
        -- Turning lets a stranded monk roll another pattern.
        advance_floor()
      end
    end
  end
end

function look_down()
  -- Give a quick tap time to show the step. Holding X extends the glance.
  if btn(5) and glance==0 then glance=14 end
  if glance>1 or not btn(5) then glance=max(0,glance-1) end
  local target=glance>0 and 17 or 77
  if horizon!=target then
    horizon+=mid(-10,target-horizon,10)
    changed=true
  end
end

function eye_height()
  local x,y=flr(px),flr(py)
  local u,v=px-x-0.5,py-y-0.5
  local h=height(x,y)
  return 0.69+h+(height(x+sgn(u),y)-h)*abs(u)
    +(height(x,y+sgn(v))-h)*abs(v)
end
