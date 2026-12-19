pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
-- maze 08
-- cathedral of the last light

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
end

function reset_view()
 px,py=12.5,36.5
 facing=0
 phase=0
 queued=nil
 look=0
 hint=nil
 horizon=77
 music(0,180)
 changed=true
end

function _init()
 held={}
 build()
 stone()
 make_mist()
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
  if mget(flr(py+vy),flr(px+vx))>=16 then
   return
  end
  -- fade only on a committed step through the portal.
  -- the outer galleries also extend south of row 30.
  if abs(px-12.5)<1.5 and (py>=30)!=(py+vy>=30) then
   music(-1,95)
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
 if btn(5) and not held[5] then
  look=1-look
  hint=0
 end
 held[5]=btn(5)
 local aim=77+look*54
 if horizon!=aim then
  horizon+=mid(-5,aim-horizon,5)
  changed=true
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
  local south=py>=30
  px,py=fromx+mx*t,fromy+my*t
  if south!=(py>=30) and abs(px-12.5)<1.5 then
   if south then music(3,380) else music(0,260) end
  end
  facing=(froma+ma*t*t*(3-2*t))%1
  changed=true
  phase=phase==frames and 0 or phase+1
 end
 -- show once per walk, just beyond the tunnel mouth
 if hint==nil and py<=29.5 then
  hint=120
 elseif hint and hint>0 then
  hint-=1
  if hint==0 then changed=true end
 end
end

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
 memcpy(0,0x6000,8192)
 poke(0x5f38,4,4,48,0)
end

function vault(fx,fy,eye)
 -- ceiling plane, five tiles between bosses
 local z=(8-eye)*64
 for row=0,horizon-36 do
  local d=z/(horizon-row)
  local u,v=-fy*d/80,fx*d/80
  tline(0,row,127,row,
   (px+d*fx)*0.8-63.5*u,
   (py+d*fy)*0.8-63.5*v,u,v)
 end
end

function height(x,y)
 local t=mget(y,x)
 return t<16 and t/4 or 0
end

function eye_height()
 local x,y=flr(px),flr(py)
 local u,v=px-x-0.5,py-y-0.5
 local h=height(x,y)
 return 0.69+h+(height(x+sgn(u),y)-h)*abs(u)
  +(height(x,y+sgn(v))-h)*abs(v)
end

-- cache draw palettes for progressively cooler stone and glass.
-- keep a glimmer in the distant windows.
function make_mist()
 radial={}
 for col=0,127 do
  local side=(col-63.5)/64
  radial[col]=1+0.4*side*side
 end
 local ramps={
  {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15},
  {0,1,2,3,4,5,6,7,8,9,10,11,12,5,14,15},
  {3,1,1,3,2,1,13,6,8,15,15,11,12,5,14,6},
  {3,1,1,3,1,1,13,13,8,13,6,11,13,1,14,13},
  {1,1,1,3,1,1,5,13,8,5,13,11,5,1,14,5},
  {1,1,1,3,1,1,1,5,8,1,5,11,1,1,14,5}
 }
 -- 0x5f60 mixes pairs of colours using a screen-space
 -- pattern. precompute each pair outside the render loop.
 -- solid arch faces use a simpler three-stage fade
 for c=0,15 do
  poke(0x4310+c,c)
  poke(0x4320+c,ramps[4][c+1])
  poke(0x4330+c,ramps[5][c+1])
 end
 poke(0x432d,5)
 poke(0x433d,1)
 for i,r in ipairs(ramps) do
  local next=ramps[i+1] or r
  for c=0,15 do
   poke(0x4400+(i-1)*16+c,r[c+1]+16*next[c+1])
  end
 end
 mist={0x0000.4,0x8020.4,0xa0a0.4,0xa4a1.4,
       0xa5a5.4,0xb5e5.4,0xf5f5.4,0xfdf7.4}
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

function view()
 local fx,fy=-sin(facing),-cos(facing)
 local eye=eye_height()
 local cx,cy=flr(px),flr(py)
 local here=mget(cy,cx)
 cls(0)
 palt(0,false)
 if cy<30 then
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
      c=oldx==12 and 1 or 0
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
    elseif plane==30 and x>=11 and x<=13 and d<16 then
     local cut=flr(horizon+(eye-1.55)*s)
     if cut>top then
      if cy>=30 then
       rectfill(col,top,col,cut,0)
      elseif sy>0 then
       local cap=max(top,flr(horizon+(eye-8)*s))
       if cut>cap then
        local u=108+flr(((px+d*rx)%1)*12)
        clip(col,cap,1,cut-cap)
        sspr(u,0,1,96,col,cap,1,cut-cap)
        clip()
        pset(col,cut,5)
       end
      end
      top=cut
     end
    end
   end
  until tile>=16
  if tile==19 and (cy>=30 or edge or y>30) then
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
   depth=depth<5 and (edge and 8 or 0) or min(40,flr(depth*1.42))
   memcpy(0x5f60,0x4400+flr(depth/8)*16,16)
   fillp(mist[depth%8+1])
   local foot=flr(horizon+(eye-level/4)*s)
   local head=flr(horizon+(eye-8)*s)
   if bottom>top then
    clip(col,top,1,bottom-top)
    sspr(u,0,1,96,col,head,1,foot-head)
    clip()
   end
   fillp()
  end
 end
 pal()
 pal(3,129,1)
end

function _draw()
 if changed then
  view()
  if hint and hint>0 then
   rectfill(22,114,105,124,0)
   print("press ",26,117,7)
   print("❎",50,117,10)
   print(" to look up",58,117,7)
  end
  changed=false
 end
end
__sfx__
401300000253002530025300253002530025300253002530025300253002530025300253002530025300253002530025300253002530025300253002530025300253002530025300253002530025300253002530
501300000f0240f0200f0200f0200f0200f0200f0200f0200f0200f0200f0200f0200f0200f0200f025000000e0240e0200e0200e0200e0200e0200e0200e0200e0200e0200e0200e0200e0200e0200e0200e025
401300000204002045000000203002035000000000000000000000000000000000000000000000020400204500000020300203500000000000000000000000000000000000000000000002040020450000000000
601300000000000000000002702027010270102701500000000000000026020260102601026015000000000000000000000000000000000000000000000000002102021010210102101500000000000000000000
50130000090240902009020090200902009020090200902009020090200902009020090200902009025000000a0240a0200a0200a0200a0200a0200a0200a0200a0200a0200a0200a0200a0200a0200a0200a025
401300000000002030020350000002040020450000000000000000000000000000000000000000000000000000000000000000002030020350000002040020450000000000000000000000000000000000000000
60130000000000000000000000000000000000000001d0201d0101d0101d0150000000000000001b0201b0101b0101b015000000000000000000000000000000000001a0201a0101a0101a015000000000000000
501300000c0240c0200c0200c0200c0200c0200c0200c0200c0200c0200c0200c0200c0200c0200c0250000009024090200902009020090200902009020090200902009020090200902009020090200902009025
401300000000000000020400204500000020300203500000000000000000000000000000000000000000000002040020450000002030020350000000000000000000002030020350000000000000000000000000
601300000000000000000002102021010210102101500000000000000000000000000000000000000002702027010270102701500000000002602026010260102601500000000000000000000000000000000000
501100000253002530025300253002530025300253002530025300253002530025300253002530025300253009530095300953009530095300953009530095300953009530095300953009530095300953009530
601100001502015020150201502015020150201502015020150201502015020150201502015020150201502015020150201502015020150201502015020150201502015020150201502015020150201502015020
541100001e5241e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201c5241c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c520
601100002603426030260302603026030260352a0342a0302a0302a0352d0342d0302d0302d0302d0302d0352c0342c0302c0302c0302c0302c0352a0342a0302a0302a035280342803028030280302803028035
501100000b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b53007530075300753007530075300753007530075300753007530075300753007530075300753007530
601100001702017020170201702017020170201702017020170201702017020170201702017020170201702013020130201302013020130201302013020130201302013020130201302013020130201302013020
541100001a5241a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201f5241f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f520
601100002a0342a0302a0302a0302a0302a0302a0302a0302a0302a035260342603026030260302603026035230342303023030230302303023035260342603026030260352b0342b0302b0302b0302b0302b035
501100000653006530065300653006530065300653006530065300653006530065300653006530065300653004530045300453004530045300453004530045300453004530045300453004530045300453004530
601100001502015020150201502015020150201502015020150201502015020150201502015020150201502017020170201702017020170201702017020170201702017020170201702017020170201702017020
601100002a0342a0302a0302a0302a0302a03528034280302803028035260342603026030260302603026035280342803028030280302803028030280302803028030280352b0342b0302b0302b0302b0302b035
501100000953009530095300953009530095300953009530095300953009530095300953009530095300953009530095300953009530095300953009530095300953009530095300953009530095300953009530
541100001a5241a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a52019524195201952019520195201952019520195201952019520195201952019520195201952019520
601100002d0342d0302d0302d0302d0302d0352b0342b0302b0302b0352a0342a0302a0302a0302a0302a03528034280302803028030280302803028030280302803028030280302803028030280302803028035
501100000253002530025300253002530025300253002530025300253002530025300253002530025300253007530075300753007530075300753007530075300753007530075300753007530075300753007530
601100001202012020120201202012020120201202012020120201202012020120201202012020120201202017020170201702017020170201702017020170201702017020170201702017020170201702017020
541100001a5241a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5241a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a520
601100002603426030260302603026030260302603026030260302603521034210302103021030210302103523034230302303023030230302303526034260302603026035280342803028030280302803028035
50110000065300653006530065300653006530065300653006530065300653006530065300653006530065300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b5300b530
541100001e5241e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201a5241a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a5201a520
601100002a0342a0302a0302a0302a0302a0302a0302a0302a0302a0352d0342d0302d0302d0302d0302d0352f0342f0302f0302f0302f0302f0352d0342d0302d0302d0352a0342a0302a0302a0302a0302a035
501100000453004530045300453004530045300453004530045300453004530045300453004530045300453009530095300953009530095300953009530095300953009530095300953009530095300953009530
601100001302013020130201302013020130201302013020130201302013020130201302013020130201302015020150201502015020150201502015020150201502015020150201502015020150201502015020
541100001c5241c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c5201c52019524195201952019520195201952019520195201952019520195201952019520195201952019520
601100002b0342b0302b0302b0302b0302b0352a0342a0302a0302a03528034280302803028030280302803528034280302803028030280302803028030280302803028035250342503025030250302503025035
501100000753007530075300753007530075300753007530075300753007530075300753007530075300753002530025300253002530025300253002530025300253002530025300253002530025300253002530
601100001702017020170201702017020170201702017020170201702017020170201702017020170201702015020150201502015020150201502015020150201502015020150201502015020150201502015020
541100001f5241f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201f5201e5241e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e5201e520
601100002603426030260302603026030260302603026030260302603523034230302303023030230302303526034260302603026030260302603026030260302603026030260302603026030260302603026035
__music__
01 00010203
00 00040506
02 00070809
01 0a0b0c0d
00 0e0f1011
00 12131014
00 150b1617
00 18191a1b
00 1c131d1e
00 1f202122
02 23242526
