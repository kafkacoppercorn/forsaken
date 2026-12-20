-- open cells encode height in quarter steps.
-- solid cells select a column of masonry.
stair_foot=7

function base_level(x,y)
  return mid(0,abs(x-12)-3,5)+mid(0,stair_foot-y,4)
end

function build()
  -- Each pair of lights defines a crossing. The last opens the chancel.
  path={{12,29},{8,22},{2,28},{-4,20},{2,14},{-3,10},{7,18},
    {17,23},{22,28},{28,20},{22,14},{28,10},{14,13}}
  station=1
  floor_clock=0
  floor_tick=0
  -- Keep the nave centered at x=12. Pack 40 bytes per column in map
  -- ram after the four rows used by the vault and tunnel textures.
  column={}
  for x=-6,30 do
    column[x]=0x2200+(x+6)*40
  end
  for y=1,38 do
    for x=-6,30 do
      local r=abs(x-12)
      local t=base_level(x,y)
      -- extend the central porch beyond the south wall
      if y>=30 and r<=2 then
        t=(r==2 or y==38) and 19 or 0
      elseif y>33 or r==18 or y==1 or y==33 then
        t=18
        if y==1 and r<=3 then
          t=32+x-9
        elseif (r==18 and y%5!=4) or (r<18 and x%3!=0) then
          t=17
        end
      elseif y>=30 and r<=4 then
        t=18
      elseif (r==3 or r==7 or r==13) and y%5==1 and y<30 then
        t=16
      end
      poke(column[x]+y,t)
    end
  end
  pause_step=false
end

function crossing()
  local start=path[station]
  local goal=path[station+1]
  -- Restore the destination before the new shaft of light appears.
  lit_stone=goal and column[goal[1]]+goal[2]
  if lit_stone then poke(lit_stone,grade[lit_stone]) end
  -- Face along the longer axis toward the next light on respawn.
  local across=goal and abs(goal[1]-start[1])>abs(goal[2]-start[2])
  checkpoint_facing=0
  if across then
    checkpoint_facing=goal[1]>start[1] and 0.25 or 0.75
  elseif goal and goal[2]>start[2] then
    checkpoint_facing=0.5
  end
  floor_clock=0
  advance_floor()
end

function reach_light()
  local goal=path[station+1]
  if goal and flr(px)==goal[1] and flr(py)==goal[2] then
    station+=1
    chime_pending=true
    crossing()
    return true
  end
end

function advance_floor()
  floor_tick=10
end

function roll_floor()
  -- A beat may arrive mid-stride. Protect both ends of a committed step.
  local a=column[flr(px)]+flr(py)
  local b=a
  if phase>0 then
    a=column[flr(fromx)]+flr(fromy)
    b=column[flr(fromx+mx)]+flr(fromy+my)
  end
  moving={}
  for addr in all(slabs) do
    local level=peek(addr)
    if level>=64 then level-=128 end
    local drop=grade[addr]-level
    local target=0
    if station<#path and altar_gap[addr] then
      target=6
    elseif lit_stone and addr!=lit_stone and addr!=a and addr!=b and rnd()<0.35 then
      target=6
    end
    -- Only animate stones that actually change height.
    if drop!=target then
      add(moving,{addr,drop,target})
    end
  end
end

function move_floor()
  if floor_tick==10 then roll_floor() end
  floor_tick-=1
  local t=1-floor_tick/10
  for slab in all(moving) do
    local addr=slab[1]
    local drop=slab[2]+(slab[3]-slab[2])*t
    -- High map values mark gaps until the stone is fully raised.
    local level=grade[addr]
    if drop>0 then level=128+level-flr(drop+0.5) end
    poke(addr,level)
  end
  changed=true
end

function close_entrance()
  -- Replace the tunnel with the rear arcade.
  -- The first three rows open sideways into both galleries.
  for y=30,38 do
    for x=8,16 do
      local r=abs(x-12)
      local t=base_level(x,y)
      if y==38 or (y>=33 and r==4) then
        t=x%3==0 and 18 or 17
      elseif r==3 and y%5==1 then
        t=16
      end
      poke(column[x]+y,t)
    end
  end
  slabs={}
  grade={}
  altar_gap={}
  for x=-5,29 do
    -- Leave the altar steps and landing beyond the gap stationary.
    for y=stair_foot,37 do
      local addr=column[x]+y
      local level=peek(addr)
      if level<16 then
        -- Keep the landing's grade for respawns, but never roll it or the alcove.
        grade[addr]=level
        local resting=(y>=30 and abs(x-12)<=4) or (y==29 and x==12)
        if not resting then add(slabs,addr) end
        if y==stair_foot then altar_gap[addr]=true end
      end
    end
  end
  crossing()
end

function height(x,y)
  local t=peek(column[x]+y)
  return t<16 and t/4 or 0
end
