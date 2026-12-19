pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
-- maze
-- movement test

function _init()
 x,y=7,5
end

function _update()
 if btnp(4) then
  _init()
  return
 end
 if btnp(0) then x=max(0,x-1) end
 if btnp(1) then x=min(14,x+1) end
 if btnp(2) then y=max(0,y-1) end
 if btnp(3) then y=min(10,y+1) end
end

function _draw()
 cls(1)
 print("maze",56,5,12)
 rectfill(2,14,125,105,0)
 rect(2,14,125,105,12)
 for i=8,120,8 do
  for j=20,100,8 do
   pset(i,j,5)
  end
 end

 -- little lantern
 local px,py=8+x*8,20+y*8
 rectfill(px-2,py-2,px+2,py+2,9)
 rectfill(px-1,py-1,px+1,py+1,10)
 pset(px,py,7)
 print("arrows move   z resets",20,114,6)
end
