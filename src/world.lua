-- open cells encode height in quarter steps.
-- solid cells select a column of masonry.
function build()
  -- store north-south runs across map ram to avoid shared sprite rows
  for y=1,38 do
    for x=1,23 do
      local r=abs(x-12)
      local t=mid(0,r-3,5)+mid(0,7-y,4)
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
    end
  end
  gates={}
  beat=0
  shifting=0
  for y=26,11,-5 do
    local gap=y>=21 and 1 or 2
    for x=2,22 do
      if abs(x-12)==gap then
        local side=x<12 and 0 or 1
        local up=(y==26 or y==21) and side or 1-side
        add(gates,{x=x,y=y,up=up,lift=1-up})
        mset(y,x,20+#gates)
      else
        mset(y,x,16)
      end
    end
  end
end

function shift_gates()
  shifting-=1
  local t=1-shifting/12
  for g in all(gates) do
    if shifting==11 then
      g.start=g.lift
      local occupied=g.x==flr(px) and g.y==flr(py)
      g.target=(g.up==beat and not occupied) and 1 or 0
    end
    g.lift=g.start+(g.target-g.start)*t*t*(3-2*t)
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
