pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
-- maze
-- 02: the quiet gallery in motion

-- # stone, a amber, b blue
plan={
 "#############",
 "#...#...#...#",
 "#.#.#.#.#.#.#",
 "#.#...#...#.#",
 "#.###.b.###.#",
 "#...#...#...#",
 "###.##.##.###",
 "#...#...#...#",
 "#.#...a...#.#",
 "#.###...###.#",
 "#...##.##...#",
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
 -- repeat one 32px flagstone with tline
 poke(0x5f38,4,4)
 for j=0,3 do
  for i=0,3 do
   mset(i,j,12+i+j*16)
  end
 end
 held={}
 make_stone()
 -- map columns 0..3 hold the repeating floor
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
   sset(96+x,y,(x==0 or y==0 or x==31 or y==31) and 0 or 1)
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

function ground(fx,fy)
 cls(0)
 for y=14,63 do
  local d=32/(y+0.5)
  local u,v=-fy*d/16,fx*d/16
  tline(0,64+y,127,64+y,
   (px+d*fx)*4-63.5*u,
   (py+d*fy)*4-63.5*v,u,v)
 end
end

-- trace rays from the moving camera
function view()
 local fx,fy=-sin(facing),-cos(facing)
 palt(0,false)
 ground(fx,fy)
 local cx,cy=flr(px),flr(py)
 local last=-1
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
  local tile,d,edge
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
  until tile!=0
  local hit=edge and py+d*ry or px+d*rx
  local u=tile-1+flr((hit%1)*32)
  local shade=mid(0,flr(d/2)+(edge and 1 or 0),3)
  if shade!=last then
   pal(13,light[shade+1])
   pal(5,dark[shade+1])
   pal(1,shade==0 and 1 or 0)
   last=shade
  end
  local h=max(1,flr(32/d+0.5))
  sspr(u,0,1,32,col,64-h,1,h*2)
 end
 pal()
end

function _draw()
 if changed then
  view()
  changed=false
 end
end
