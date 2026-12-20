-- open cells encode height in quarter steps.
-- solid cells select a column of masonry.
function base_level(x,y)
  return mid(0,abs(x-12)-3,5)+mid(0,7-y,4)
end

function build()
  -- Each pair of lights defines a crossing. The last opens the chancel.
  path={{12,29},{12,24},{4,24},{4,18},{4,10},{12,10},
    {12,18},{16,18},{16,24},{20,24},{20,16},{20,10},{12,10}}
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
      elseif r==9 and (y==9 or y==24) then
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
  local across=goal and goal[2]==start[2]
  checkpoint_facing=0
  if across then
    checkpoint_facing=goal[1]>start[1] and 0.25 or 0.75
  elseif goal and goal[2]>start[2] then
    checkpoint_facing=0.5
  end
  -- Rotate the moving bands for crossings between the galleries.
  -- Keep the previous drops so the stones settle into the new pattern.
  slabs={}
  for y=9,27 do
    for x=-5,29 do
      local tile=peek(column[x]+y)
      if tile<16 or tile>=64 then
        local along,side=y,x
        if across then along,side=x,y end
        local group=-1
        if y==9 then
          group=goal and -2 or -1
        elseif goal and along%2==1 then
          group=(side+flr(abs(along-(across and start[1] or start[2]))/4))%3
        end
        local base=base_level(x,y)
        local drop=tile>=64 and base+128-tile or 0
        if group!=-1 or drop>0 then
          add(slabs,{x=x,y=y,base=base,group=group,drop=drop})
        end
      end
    end
  end
  floor_clock=1
  floor_beat=((across and start[2] or start[1])+2)%3
  advance_floor()
end

function reach_light()
  local goal=path[station+1]
  if goal and flr(px)==goal[1] and flr(py)==goal[2] then
    station+=1
    crossing()
    return true
  end
end

function advance_floor()
  floor_beat=(floor_beat+1)%3
  floor_tick=10
end

function move_floor()
  floor_tick-=1
  local t=1-floor_tick/10
  for slab in all(slabs) do
    if floor_tick==9 then
      local occupied=slab.x==flr(px) and slab.y==flr(py)
      -- A beat can arrive mid-stride. Keep both ends of the step solid.
      if phase>0 then
        occupied=(slab.x==flr(fromx) and slab.y==flr(fromy))
          or (slab.x==flr(fromx+mx) and slab.y==flr(fromy+my))
      end
      slab.start=slab.drop
      slab.target=(occupied or slab.group==-1 or slab.group==floor_beat) and 0 or 6
    end
    slab.drop=slab.start+(slab.target-slab.start)*t
    -- High map values mark gaps and encode the visible sunken height.
    local level=slab.base
    if slab.drop>0 then level=128+level-flr(slab.drop+0.5) end
    poke(column[slab.x]+slab.y,level)
  end
  changed=true
end

function close_entrance()
  crossing()
  -- no passage remains behind the monk
  for y=30,38 do
    for x=8,16 do
      local r=abs(x-12)
      local t=0
      if y==38 or r==4 then t=20
      elseif r==3 and y%5==1 then t=16 end
      poke(column[x]+y,t)
    end
  end
end

function height(x,y)
  local t=peek(column[x]+y)
  return t<16 and t/4 or 0
end
