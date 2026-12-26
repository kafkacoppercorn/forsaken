function vault(fx,fy,eye)
  -- ceiling plane, five tiles between bosses
  local z=(8-eye)*64
  for row=0,min(127,horizon-36) do
    local d=z/(horizon-row)
    local u,v=-fy*d/80,fx*d/80
    tline(0,row,127,row,
      (px+d*fx)*0.8-63.5*u,
      (py+d*fy)*0.8-63.5*v,u,v)
  end
end

function tunnel_planes(fx,fy,eye)
  poke(0x5f38,8,2,52,0)
  for row=0,min(127,horizon-1) do
    local d=(1.55-eye)*64/(horizon-row)
    local u,v=-fy*d/32,fx*d/32
    tline(0,row,127,row,
      (px+d*fx)*2-63.5*u,(py+d*fy)*2-63.5*v,u,v)
  end
  -- The tunnel locks the view straight ahead. Stop at the threshold.
  local floor_top=min(128,flr(horizon+eye*64/max(0.125,py-30))+1)
  for row=floor_top,127 do
    local d=eye*64/(row-horizon)
    local step=d/32
    tline(0,row,127,row,px*2-63.5*step,(py-d)*2,step,0)
  end
  poke(0x5f38,4,4,48,0)
end

-- draw the pointed stone ribs between pairs of piers
function rib(col,x,s,eye,top)
  local r=abs(x-12.5)
  if r>7 then r=abs(r-10) end
  if r>2.5 then return top end
  local z=3.6+sqrt(max(0,12.25-(r+1)^2))
  local b=flr(horizon+(eye-z)*s)
  if b>top then
    local a=max(top,b-flr(s*0.55))
    local crown=max(top,flr(horizon+(eye-8)*s))
    rectfill(col,crown,col,b,1)
    rectfill(col,a,col,b,5)
    pset(col,b,13)
    pset(col,a,13)
    if b-a>4 then pset(col,b-2,1) end
    if r<0.11 then pset(col,b,10) end
    if abs(r-2.1)<0.24 then
      local jewel=flr(horizon+(eye-7.12)*s)
      local h=(0.24-abs(r-2.1))*s
      if h>0 and jewel-h>=top then
        rectfill(col,jewel-h,col,jewel+h,12)
      end
    end
    return b+1
  end
  return top
end

function corridor_title(fx,fy,eye)
  -- keep the roots dimly visible behind the opening title.
  local shade=mid(0,flr((py-35.5)*5),5)
  if shade>0 then
    fillp((mist[9-shade]&0xffff)|0x0.8)
    rectfill(0,0,127,127,0)
    fillp()
  end

  -- the transparent lettering spans the open passage at y=35.
  -- One screen pixel per letter pixel at the starting distance.
  local density=64/2.5
  local h=title_height/density
  for col=0,127 do
    local side=(col-63.5)/64
    local ry=fy+fx*side
    if abs(ry)>0.001 then
      local d=(35-py)/ry
      if d>=0.0625 then
        local x=px+d*(fx-fy*side)
        local u=flr((x-12.5)*density+title_width/2+0.001)
        if u>=0 and u<title_width then
          local s=64/d
          sspr(40+u,96,1,title_height,col,horizon+(eye-0.98-h/2)*s,1,flr(s*h+0.5))
        end
      end
    end
  end
end

-- A short white flare followed by a slower retreat into the glass.
function window_light(x,y)
  local strength=min(1,min(light_frame/10,(72-light_frame)/52))
  local r=flr(28*strength)
  if r<1 then return end
  clip(0,0,128,horizon)
  fillp(0x7bde.8)
  circfill(x,y,r,9)
  fillp(0xa5a5.8)
  circfill(x,y,r*0.68,10)
  fillp()
  for i=0,7 do
    local angle=i/8
    local reach=r*(i%2==0 and 1.15 or 0.65)
    line(x,y,x+cos(angle)*reach,y+sin(angle)*reach,10)
  end
  circfill(x,y,r*0.4,10)
  circfill(x,y,r*0.29,7)
  clip()
end

-- A translucent shaft and a bright pool on the destination stone.
function shaft(col,u,s,foot,top)
  local r=abs(u)
  if r>0.48 or foot<top then return end
  local h=s*sqrt(0.24-r*r)*0.32
  fillp(r<0.17 and 0xa5a5.8 or 0x7bde.8)
  rectfill(col,top,col,foot,r<0.3 and 10 or 9)
  fillp()
  if r<0.035 then rectfill(col,top,col,foot,10) end
  rectfill(col,max(top,foot-h),col,foot+h,r<0.28 and 7 or 10)
  return true
end

-- Project the sliding doors onto the stone one pace ahead.
function hatch_doors()
  local open=mid(0,(lid-7)/20,1)
  for row=30,min(87,127-horizon) do
    local depth=44.16/row
    local w=flr(30/depth)
    local gap=flr(w*open)
    local y=horizon+row
    line(63-w,y,64+w,y,0)
    if row==30 or row==87 then
      line(63-w,y,64+w,y,5)
    else
      for side=-1,1,2 do
        local x=side<0 and 63 or 64
        if gap<w then
          local band=abs(abs(depth-1)-0.29)
          local c=band<0.04 and 1 or (flr(depth*80)%8==0 and 2 or 4)
          line(x+side*gap,y,x+side*w,y,c)
        end
        pset(x+side*w,y,5)
      end
    end
  end
  if open<0.8 then
    for side=-1,1,2 do
      circ(64+side*(5+30*open),horizon+44,2,9)
    end
  end
end

function draw_hatch()
  cls(0)
  if hatch>=29 then return end
  local r=49+flr((hatch-11)^2/3)
  rect(62-r,62-r,65+r,65+r,1)
  rect(61-r,61-r,66+r,66+r,5)
  for i=1,4 do
    local w=flr(r*i/5)
    rect(63-w,63-w,64+w,64+w,i==4 and 5 or 1)
  end
end

function view()
  candles_in_view=false
  local light_x,light_y
  local fx,fy=-sin(facing),-cos(facing)
  local eye=eye_height()
  local goal=entered and path[station+1]
  local depth,lateral,scale,foot_y,visible
  if goal then
    local dx,dy=goal[1]+0.5-px,goal[2]+0.5-py
    depth,lateral=dx*fx+dy*fy,dy*fx-dx*fy
    scale=64/max(0.25,depth)
    local level=peek(column[goal[1]]+goal[2])
    if level>=64 then level-=128 end
    foot_y=horizon+(eye-level/4)*scale
  end
  local cx,cy=flr(px),flr(py)
  local here=peek(column[cx]+cy)
  if here>=64 then here-=128 end
  cls(0)
  palt(0,false)
  if entered then
    vault(fx,fy,eye)
    rectfill(0,horizon-35,127,horizon,3)
    rectfill(0,horizon-20,127,horizon,1)
  else
    tunnel_planes(fx,fy,eye)
  end
  for col=0,127 do
    local side=(col-63.5)/64
    local rx,ry=fx-fy*side,fy+fx*side
    local sx,sy=sgn(rx),sgn(ry)
    local ax=1/max(abs(rx),0.0001)
    local ay=1/max(abs(ry),0.0001)
    local tx=(0.5+sx*(cx+0.5-px))*ax
    local ty=(0.5+sy*(cy+0.5-py))*ay
    local offset=sy>0 and 0 or 1
    local x,y=cx,cy
    local tile,d,edge,s
    local bottom,top,level=128,0,here
    repeat
      local oldx,oldy=x,y
      edge=tx<ty
      if edge then
        x+=sx
        d=tx
        tx+=ax
      else
        y+=sy
        d=ty
        ty+=ay
      end
      tile=peek(column[x]+y)
      if tile>=64 then tile-=128 end
      s=64/(d<0.125 and 0.125 or d)
      if not entered and oldy>=30 then
        bottom=min(bottom,flr(horizon+eye*s)+1)
      elseif d<4 or tile!=level then
        local floor=flr(horizon+(eye-level*0.25)*s)
        if floor<bottom then
          local gap=peek(column[oldx]+oldy)>=64 or (lid>0 and oldx==15 and oldy==37)
          rectfill(col,floor,col,bottom-1,gap and 0 or 2)
          if d<14 and floor+1<bottom then pset(col,floor,0) end
          bottom=floor
        end
        if tile<16 and tile!=level then
          local lip=flr(horizon+(eye-tile*0.25)*s)
          if lip<bottom then
            -- Project the nearest slab corner to a single screen column.
            local face=1
            if entered and d<12 then
              local hit=edge and py+d*ry or px+d*rx
              local offset=(hit+0.5)%1-0.5
              local pixels=offset*s*(edge and rx or -ry)
              if pixels>=-0.5 and pixels<0.5 then face=0 end
            end
            rectfill(col,lip,col,bottom-1,face)
            if face!=0 then pset(col,lip,2) end
            bottom=lip
          end
          level=tile
        end
      end
      if not edge then
        local plane=y+offset
        if plane%5==2 and plane>=7 and (plane<=27 or (entered and abs(x-12)<=2)) then
          top=rib(col,px+d*rx,s,eye,top)
        elseif not entered and plane==30 and x>=11 and x<=13 then
          local cut=flr(horizon+(eye-1.55)*s)
          top=max(top,cut+1)
          if top<bottom then rectfill(col,top,col,bottom-1,0) end
        end
      end
    until tile>=16
    if tile==19 and (cy>=30 or edge or y>30) then
      local hit=edge and py+d*ry or px+d*rx
      local u=32+flr((hit%4)*16)
      local head=flr(horizon+(eye-1.55)*s)
      local foot=flr(horizon+eye*s)
      if bottom>top and foot>head then
        clip(col,top,1,bottom-top)
        sspr(u,112,1,16,col,head,1,foot-head)
        clip()
      end
    else
      if tile==19 then tile=18 end
      local hit=edge and py+d*ry or px+d*rx
      local u=tile>=32 and (tile-32)*12 or 84+(tile-16)*12
      u+=flr((hit%1)*12)
      -- Anchor the masonry to the original grade on this side of the wall.
      local base=base_level(edge and x-sx or x,edge and y or y-sy)
      local foot=flr(horizon+(eye-base/4)*s)
      local head=flr(horizon+(eye-8)*s)
      if bottom>top then
        clip(col,top,1,bottom-top)
        sspr(u,0,1,96,col,head,1,foot-head)
        if foot<bottom then rectfill(col,foot,col,bottom-1,1) end
        if light_frame and light_frame<72 and fall==0 and tile>=32
          and abs(hit-12.5)<=0.8/s then
          light_x=col+(12.5-hit)*s*(-fy)
          light_y=head+(foot-head)*0.375
        end
        if u>=27 and u<=55 then candles_in_view=true end
        clip()
      end
    end
    if goal and depth>0 and depth<d then
      visible=shaft(col,side*depth-lateral,scale,foot_y,max(0,horizon+(eye-8)*scale)) or visible
    end
  end
  pal()
  -- Keep the glint on the bearing of a light hidden behind a pier.
  if goal and not visible and phase==0 then
    local x=lateral<0 and 4 or 123
    if depth>0 then x=mid(4,64+lateral*scale,123) end
    local y=horizon-10
    line(x-3,y,x+3,y,9)
    line(x,y-5,x,y+5,10)
    pset(x,y,7)
  end
  if lid>0 and px==14.5 and py==37.5 and facing==0.25 then hatch_doors() end
  if light_x then window_light(light_x,light_y) end
  if not entered then corridor_title(fx,fy,eye) end
  pal(3,129,1)
  if not entered then
    pal(15,9,1)
    pal(8,4,1)
    pal(14,3,1)
    pal(11,139,1)
  end
end
