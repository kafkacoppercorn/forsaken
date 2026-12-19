-- paint an atlas at startup: seven bays of stained
-- glass, a fluted pier, a lancet and a blind wall
function stone()
  cls(0)
  srand(32)
  for y=0,95,4 do
    for x=-4,120,8 do
      local l=x+y%8
      rectfill(l,y,l+6,y+2,rnd()<0.3 and 1 or 5)
      line(l,y,l+6,y,1)
    end
  end
  for i=0,2 do
    local x=84+i*12
    for y in all({4,19,64,87,92}) do
      rectfill(x,y,x+11,y+2,0)
      line(x,y,x+11,y,13)
      line(x,y+1,x+11,y+1,5)
    end
  end
  for x=84,95 do
    local c=({0,1,5,13,5,1,5,13,5,1,1,0})[x-83]
    for y=8,85 do
      if y%22>1 then pset(x,y,c) end
    end
  end
  for y=5,61 do
    local w=min(4,flr(sqrt(y-5)*1.3))
    line(101-w,y,101+w,y,0)
    for x=1-w,w-1 do
      if x!=0 and y%9!=0 then
        pset(101+x,y,({12,13,6,12,2})[1+flr((y+abs(x)*3)/5)%5])
      end
    end
  end
  for x in all({89,101,113}) do
    line(x,77,x,85,0)
    circfill(x,77,2,4)
    line(x,74,x,78,10)
    pset(x,77,7)
  end
  -- radial leadwork and concentric petals
  for y=-32,32 do
    for x=-32,32 do
      local r=sqrt(x*x+y*y)
      local a=atan2(x,y)
      local k=abs(sin(a*8))
      local c=0
      if r<32 then
        if r>30 or abs(r-27)<0.7 or abs(r-10)<0.7 then
          c=15
        elseif r<4 then
          c=r<3 and 7 or 10
        elseif k>0.18 and r<26 then
          local petal=abs(r-18)-k*7
          c=petal<0 and (petal<-2 and 12 or 7) or 2
          if r<10 then c=9 end
        elseif r>28 and k>0.3 then c=12 end
        pset(41+x,36+y,c)
      end
    end
  end
  for x=5,77,12 do
    for y=70,87 do
      local w=min(3,flr((y-70)/2))
      line(x-w,y,x+w,y,0)
      if w>0 then line(x-w+1,y,x+w-1,y,y%5==0 and 9 or 10) end
      pset(x,y,7)
    end
  end
  -- white altar cloth, gold embroidery and paired candles
  rectfill(25,79,57,95,1)
  rectfill(28,85,54,95,5)
  rectfill(29,86,53,92,6)
  rectfill(27,84,55,86,7)
  rectfill(37,84,45,95,2)
  rect(37,84,45,95,9)
  line(41,85,41,93,10)
  line(39,88,43,88,10)
  for x in all({29,32,50,53}) do
    line(x,80,x,83,7)
    pset(x,79,9)
    pset(x,78,10)
  end
  -- a repeating panel of the vaulted roof
  for i=0,31 do
    pset(i,96+i,1)
    pset(i,127-i,1)
  end
  for i=0,3 do
    for j=0,3 do
      mset(48+i,j,192+i+16*j)
    end
  end
  line(14,112,18,112,5)
  line(16,109,16,115,5)
  pset(16,112,15)
  -- hand-lettered blackletter in the strip beside the ceiling tile.
  local title={
    "..##....## ....... ...... ....... ....... ...#.... ....... ........",
    ".########. ....... ...... ....... ....... ..##.... ....... ........",
    "###...##.. ....... ...... ....... ....... .###.... ....... ........",
    "#..##.#... ....... ...... ....... ....... ..##.... ....... ........",
    "...##.#... ...#... .#..#. ....#.. ..#.... ..##..#. ...#... .#..#...",
    "...##..... ..####. ###.## ..####. .####.. ..##.### ..###.. ###.##..",
    ".######... .##..## .###.. .##..#. .#..##. ..###.#. .##.##. .###.##.",
    "##.##..#.. ##...## .##... ###.... ....##. ..##.#.. ##...## .##..##.",
    "...##..... ##...## .##... .###... ..####. ..###... ##..##. .##..##.",
    "...##..... ##...## .##... ..###.. .##.##. ..####.. #####.. .##..##.",
    "...##..... ##...## .##... ....### ##..##. ..##.##. ##..... .##..##.",
    "...##..... .##.##. .##... .#...## ##..##. ..##.##. .##..#. .##..##.",
    ".###...... ..###.. ..##.. .#####. .###.## ...#..## ..####. ..##..##",
    "##........ ...#... ..#... ...#... ..#..#. ......#. ...#... ..#...#.",
  }
  title_width=#title[1]
  title_height=#title
  for y,row in ipairs(title) do
    for x=1,title_width do
      if sub(row,x,x)=="#" then
        local c=y<=2 and 7 or y>=12 and 9 or 15
        pset(39+x,95+y,c)
      end
    end
  end
  memcpy(0,0x6000,8192)
  poke(0x5f38,4,4,48,0)
end
