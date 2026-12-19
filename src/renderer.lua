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
  -- let the tunnel emerge from black during the first forward step.
  local shade=mid(0,flr((py-35.5)*8),8)
  if shade==8 then
    cls(0)
  elseif shade>0 then
    fillp(mist[9-shade]&0xffff)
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
  cls(0)
  palt(0,false)
  if entered then
    vault(fx,fy,eye)
    rectfill(0,horizon-35,127,horizon,3)
    rectfill(0,horizon-20,127,horizon,1)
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
      s=64/(d<0.125 and 0.125 or d)
      if d<4 or tile!=level then
        local floor=flr(horizon+(eye-level*0.25)*s)
        if floor<bottom then
          local c=1
          if d>14 then c=1
          elseif oldy>=30 and oldx>=11 and oldx<=13 then
            c=(entered or oldx==12) and 1 or 0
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
      if not edge and x>=10 and x<=14 then
        local plane=y+offset
        if plane%5==2 and plane>=7 and plane<=27 then
          top=rib(col,px+d*rx,s,eye,top)
        elseif not entered and plane==30 and x>=11 and x<=13 then
          local cut=flr(horizon+(eye-1.55)*s)
          if cut>top then
            rectfill(col,top,col,cut,0)
            top=cut
          end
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
      -- the tunnel is unlit. leave a faint joint at close range
      if bottom>top then
        rectfill(col,top,col,bottom-1,d>14 and 1 or 0)
        if d<1.6 then
          pset(col,bottom-1,1)
          if (edge and abs(fx)>0.8) or y==38 then
            local joint=edge and py+d*ry or px+d*rx
            for j=0,3 do
              local row=flr(horizon+(eye-j*0.4)*s)
              if row>=top then pset(col,row,1) end
              if abs((joint+j*0.5)%1-0.5)<0.012 then
                local a=max(top,row-flr(0.4*s))
                if a<row then line(col,a,col,row,1) end
              end
            end
          end
        end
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
end
