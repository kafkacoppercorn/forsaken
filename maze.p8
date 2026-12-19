pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
-- maze
-- 01: the quiet gallery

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

function wall(x,y)
 return sub(plan[y],x,x)
end

function reset_view()
 px,py=7,12
 facing=0
 changed=true
end

function _init()
 dx={0,1,0,-1}
 dy={-1,0,1,0}
 make_stone()
 reset_view()
end

function _update()
 if btnp(4) then
  reset_view()
 elseif btnp(0) or btnp(1) then
  facing=(facing+(btnp(0) and -1 or 1))%4
  changed=true
 elseif btnp(2) or btnp(3) then
  local step=btnp(2) and 1 or -1
  local x=px+dx[facing+1]*step
  local y=py+dy[facing+1]*step
  if wall(x,y)=="." then
   px,py=x,y
   changed=true
  end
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

function ground()
 cls(0)
 rectfill(0,78,127,127,1)
 for i=-5,4 do
  line(64+(2*i+1)*14,78,64+(2*i+1)*64,127,0)
 end
 for d=0,2 do
  local h=flr(32/(d+0.5)+0.5)
  line(0,63+h,127,63+h,0)
  if d>0 then line(0,64-h,127,64-h,1) end
 end
end

-- trace one ray per column from the tile centre.
-- distances are measured along the camera axis.
function view()
 ground()
 palt(0,false)
 local fx,fy=dx[facing+1],dy[facing+1]
 local last=-1
 for col=0,127 do
  local side=(col-63.5)/64
  local rx,ry=fx-fy*side,fy+fx*side
  local sx,sy=sgn(rx),sgn(ry)
  local ax,ay=1/abs(rx),1/abs(ry)
  local tx,ty=ax/2,ay/2
  local x,y=px,py
  local tile,d,u,edge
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
   tile=wall(x,y)
  until tile!="."
  u=flr(((0.5+d*(edge and ry or rx))%1)*32)
  if tile=="a" then u+=32 end
  if tile=="b" then u+=64 end
  local shade=mid(0,flr(d/2)+(edge and 1 or 0),3)
  if shade!=last then
   pal(13,({13,5,1,0})[shade+1])
   pal(5,({5,1,1,0})[shade+1])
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
