-- open cells encode height in quarter steps.
-- solid cells select a column of masonry.
function base_level(x,y)
  return mid(0,abs(x-12)-3,5)+mid(0,7-y,4)
end

function build()
  slabs={}
  floor_clock=0
  floor_tick=0
  -- The first crossing lines up with the aisle after the approach step.
  floor_beat=1
  -- store north-south runs across map ram to avoid shared sprite rows
  for y=1,38 do
    for x=1,23 do
      local r=abs(x-12)
      local t=base_level(x,y)
      -- extend the central porch beyond the south wall
      if y>=30 and r<=2 then
        t=(r==2 or y==38) and 19 or 0
      elseif y>33 or r==11 or y==1 or y==33 then
        t=18
        if y==1 and r<=3 then
          t=32+x-9
        elseif (r==11 and y%5!=4) or (r<11 and x%3!=0) then
          t=17
        end
      elseif y>=30 and r<=4 then
        t=18
      elseif (r==3 or r==7) and y%5==1 and y<30 then
        t=16
      elseif r==9 and (y==9 or y==24) then
        t=16
      end
      mset(y,x,t)
      if t<16 and y>=9 and y<=27 and y%2==1 then
        local row=(27-y)/2
        add(slabs,{x=x,y=y,base=t,group=(x+flr(row/2))%3,drop=0})
      end
    end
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
      slab.target=(occupied or slab.group==floor_beat) and 0 or 6
    end
    slab.drop=slab.start+(slab.target-slab.start)*t
    -- High map values mark gaps and encode the visible sunken height.
    local level=slab.base
    if slab.drop>0 then level=128+level-flr(slab.drop+0.5) end
    mset(slab.y,slab.x,level)
  end
  changed=true
end

function close_entrance()
  -- no passage remains behind the monk
  for y=30,38 do
    for x=8,16 do
      local r=abs(x-12)
      local t=0
      if y==38 or r==4 then t=20
      elseif r==3 and y%5==1 then t=16 end
      mset(y,x,t)
    end
  end
end

function height(x,y)
  local t=mget(y,x)
  return t<16 and t/4 or 0
end
