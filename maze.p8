pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
-- maze
-- 03: the high gallery

-- # stone, a amber, b blue
plan={
 "#############",
 "#...#...#...#",
 "#.#.#.#.#.#.#",
 "#.#...#...#.#",
 "#.###.b.###.#",
 "#...#...#...#",
 "###.......###",
 "#...a...a...#",
 "#.#.......#.#",
 "#.##a...a##.#",
 "#...#...#...#",
 "###.......###",
 "#############"
}

function reset_view()
 px,py=7.5,12.5
 facing=0
 phase=0
 queued=nil
 changed=true
end

function _init()
 held={}
 make_stone()
 -- store texture offsets in the map
 local tiles={["."]=0,["#"]=1,a=33,b=65}
 for y,row in ipairs(plan) do
  for x=1,#row do
   mset(x+4,y,tiles[sub(row,x,x)])
  end
 end
 reset_view()
end

function begin_move(key)
 local vx,vy,turn=0,0,0
 if key<2 then
  turn=key==0 and -0.25 or 0.25
  frames=9
 else
  local step=key==2 and 1 or -1
  vx=-sin(facing)*step
  vy=-cos(facing)*step
  if mget(flr(px+vx)+4,flr(py+vy))!=0 then
   return
  end
  frames=8
 end
 fromx,fromy,froma=px,py,facing
 mx,my,ma=vx,vy,turn
 phase=1
end

function _update()
 if btnp(4) then
  reset_view()
  return
 end
 -- buffer one fresh tap, never a key repeat
 for i=0,3 do
  if btn(i) and not held[i] then queued=i end
  held[i]=btn(i)
 end
 if phase==0 then
  local key=queued
  queued=nil
  if not key then
   for i=0,3 do
    if held[i] then key=i break end
   end
  end
  if key then begin_move(key) end
 end
 if phase>0 then
  local t=phase/frames
  -- ease turns, keep walking speed steady across tiles
  px,py=fromx+mx*t,fromy+my*t
  facing=(froma+ma*t*t*(3-2*t))%1
  changed=true
  phase=phase==frames and 0 or phase+1
 end
end

-- build three wall textures in sprite ram
function make_stone()
 srand(73)
 for y=0,31 do
  for x=0,31 do
   local u=(x+flr(y/8)*8)%16
   local v=y%8
   local c=5
   if rnd()<0.08 then c=13 end
   if v==1 or u==1 then c=13 end
   if v==7 or u==15 then c=1 end
   if v==0 or u==0 then c=0 end
   sset(x,y,c)
   -- upper course with a recessed cornice
   sset(x,y+32,y==30 and 13 or y>27 and 0 or c)
   for i=1,2 do
    local k=c
    local r=abs(x-15.5)
    local h=abs(y-15.5)
    if r<6 and h+r<13 then
     k=0
     if r<4 and h+r<11 then
      k=i==1 and 9 or 12
      if r<2 and h<8 then
       k=i==1 and 10 or 7
      end
     end
    end
    sset(x+i*32,y,k)
   end
  end
 end
end

-- all three routes climb one storey over three tiles.
-- use the same height for the eye and the floor seams.
function level(y)
 return mid(0,(11-y)/3,1)
end

-- trace rays from the moving camera
function view()
 local fx,fy=-sin(facing),-cos(facing)
 palt(0,false)
 cls(0)
 local eye=level(py)+0.5
 -- the outer passages have low ceilings
 local low=py>=11 or py<5
 local cx,cy=flr(px),flr(py)
 local light={13,5,1,0}
 local dark={5,1,1,0}
 for col=0,127 do
  local side=(col-63.5)/64
  local rx,ry=fx-fy*side,fy+fx*side
  local sx,sy=sgn(rx),sgn(ry)
  local ax=1/max(abs(rx),0.0001)
  local ay=1/max(abs(ry),0.0001)
  local tx=(0.5+sx*(cx+0.5-px))*ax
  local ty=(0.5+sy*(cy+0.5-py))*ay
  local x,y=cx+4,cy
  local tile,d,edge,wy
  local bottom,top=128,0
  pal(1,1)
  pal(5,5)
  repeat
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
   tile=mget(x,y)
   wy=edge and py+d*ry or y+(sy<0 and 1 or 0)
   local scale=64/max(0.125,d)
   local floor=64+flr((eye-level(wy))*scale+0.5)
   -- draw only the visible strip of each slab
   if floor<bottom then
    rectfill(col,floor,col,bottom-1,1)
    pset(col,floor,0)
    if floor+3<bottom and not edge then pset(col,floor+1,5) end
    bottom=floor
   end
   -- project each ceiling seam and the masonry above
   -- openings into the low passages
   local roof=wy<=5 and 2 or wy>=11 and 1 or 3
   local cut=64+flr((eye-roof)*scale+0.5)
   if cut>top then
    if not low and not edge and (wy==5 or wy==11) then
     local u=flr(((px+d*rx)%1)*32)
     local h=max(1,flr(scale+0.5))
     local cap=max(top,64+flr((eye-3)*scale+0.5))
     if cut>cap then
      clip(col,cap,1,cut-cap)
      pal(13,5)
      pal(5,1)
      for j=1,3-roof do
       sspr(u,32,1,32,col,cut-j*h,1,h)
      end
      pal(5,5)
      pal(13,13)
      clip()
     end
    else
     pset(col,cut-1,1)
    end
    top=cut
   end
  until tile!=0
  local hit=edge and py+d*ry or px+d*rx
  local u=tile-1+flr((hit%1)*32)
  local shade=mid(0,flr(d/2)+(edge and 1 or 0),3)
  pal(13,light[shade+1])
  pal(5,dark[shade+1])
  pal(1,shade==0 and 1 or 0)
  local h=max(1,flr(64/d+0.5))
  local foot=64+flr((eye-level(wy))*64/d+0.5)
  local roof=wy>=11 and 1 or wy<=5 and 2 or 3
  local head=64+flr((eye-roof)*64/d+0.5)
  top=max(top,head)
  if bottom>top then
   clip(col,top,1,bottom-top)
   sspr(u,0,1,32,col,foot-h,1,h)
   local row=foot-h
   while row>top do
    row-=h
    sspr(u%32,32,1,32,col,row,1,h)
   end
   clip()
  end
 end
 pal()
end

function _draw()
 if changed then
  view()
  changed=false
 end
end
