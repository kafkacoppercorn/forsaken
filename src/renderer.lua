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
  if r>2.5 then return top end
  local z=3.6+sqrt(max(0,12.25-(r+1)^2))
  local b=flr(horizon+(eye-z)*s)
  if b>top then
    local a=max(top,b-flr(s*0.55))
    local crown=max(top,flr(horizon+(eye-8)*s))
    if s<7 then memcpy(0x5f00,s<3.6 and 0x4330 or 0x4320,16) end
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
    if s<7 then memcpy(0x5f00,0x4310,16) end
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
  -- both the viewer and the title are inside the straight tunnel.
  for col=0,127 do
    local side=(col-63.5)/64
    local ry=fy+fx*side
    if abs(ry)>0.001 then
      local d=(35-py)/ry
      if d>=0.0625 then
        local x=px+d*(fx-fy*side)
        local u=flr((x-12.5)*24+title_width/2)
        if u>=0 and u<title_width then
          local s=64/d
          sspr(40+u,96,1,title_height,col,horizon+(eye-1.32)*s,1,s*0.68)
        end
      end
    end
  end
end

function view()
  candles_in_view=false
  local fx,fy=-sin(facing),-cos(facing)
  local eye=eye_height()
  local cx,cy=flr(px),flr(py)
  local here=mget(cy,cx)
  if gates[here-20] then here=0 end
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
      tile=mget(y,x)
      local gate=gates[tile-20]
      if gate then tile=0 end
      s=64/(d<0.125 and 0.125 or d)
      if not entered and oldy>=30 then
        bottom=min(bottom,flr(horizon+eye*s)+1)
      elseif gate or d<4 or tile!=level then
        local floor=flr(horizon+(eye-level*0.25)*s)
        if floor<bottom then
          local c=1
          if d>14 then c=1
          elseif oldy>=30 and oldx>=11 and oldx<=13 then
            c=1
          elseif oldx>=11 and oldx<=13 and level<4 then
            c=d<6 and 2 or 1
          elseif d<3 and (oldx+oldy)%2==0 then c=5 end
          rectfill(col,floor,col,bottom-1,c)
          if d<14 and floor+1<bottom then pset(col,floor,0) end
          if edge and oldy<30 and d<6 and (max(oldx,x)==11 or max(oldx,x)==14) then
            pset(col,floor,4)
          end
          bottom=floor
        end
        if tile<16 and tile!=level then
          local lip=flr(horizon+(eye-tile*0.25)*s)
          if lip<bottom then
            rectfill(col,lip,col,bottom-1,1)
            pset(col,lip,d<10 and 13 or d<16 and 5 or 1)
            bottom=lip
          end
          level=tile
        end
      end
      if gate and gate.lift>0 and bottom>top then
        -- Slide the fluted shaft below the floor, leaving the view above it open.
        local hit=edge and py+d*ry or px+d*rx
        local head=flr(horizon+(eye-2.6*gate.lift)*s)
        if head<bottom then
          clip(col,top,1,bottom-top)
          sspr(84+flr((hit%1)*12),0,1,32,col,head,1,2.6*s)
          pset(col,head,10)
          rectfill(col,head+1.95*s,col,head+2.03*s,9)
          pset(col,head+1.95*s,10)
          clip()
          bottom=max(top,head)
        end
      end
      if not edge and x>=10 and x<=14 then
        local plane=y+offset
        if plane%5==2 and plane>=7 and plane<=27 then
          top=rib(col,px+d*rx,s,eye,top)
        elseif not entered and plane==30 and x>=11 and x<=13 then
          local cut=flr(horizon+(eye-1.55)*s)
          top=max(top,cut+1)
          if top<bottom then rectfill(col,top,col,bottom-1,0) end
        end
      end
    until tile>=16
    if tile==20 then
      -- the south end dissolves into the same blue as the distance
      if bottom>top then
        rectfill(col,top,col,bottom-1,1)
        local h=horizon-22
        if top<h then
          rectfill(col,top,col,h,3)
          fillp(0xa5a5)
          rectfill(col,max(top,h-6),col,min(bottom-1,h+6),0x31)
          fillp()
        end
      end
    elseif tile==19 and (cy>=30 or edge or y>30) then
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
      -- leave the nearest piers sharp, then blend out to 28 tiles
      local depth=d*radial[col]
      if entered and y>=30 and x>=8 and x<=16 then depth+=y-25 end
      depth=depth<5 and (edge and 8 or 0) or min(40,flr(depth*1.42))
      memcpy(0x5f60,0x4400+flr(depth/8)*16,16)
      fillp(mist[depth%8+1])
      local foot=flr(horizon+(eye-level/4)*s)
      local head=flr(horizon+(eye-8)*s)
      if bottom>top then
        clip(col,top,1,bottom-top)
        sspr(u,0,1,96,col,head,1,foot-head)
        if u>=27 and u<=55 then candles_in_view=true end
        clip()
      end
      fillp()
    end
  end
  pal()
  if not entered then corridor_title(fx,fy,eye) end
  pal(3,129,1)
  if not entered then
    pal(15,9,1)
    pal(8,4,1)
    pal(14,3,1)
    pal(11,139,1)
  end
end
