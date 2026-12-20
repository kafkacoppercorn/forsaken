function load_voices()
  -- expand the two voices before building the map and textures
  local pcm={2,29,54,75,93,108,119,125,128,132,140,152,169,191,218,249}
  for i=0,11135 do
    local b=peek(i)
    poke(0x8000+i*2,pcm[1+(b&15)],pcm[1+flr(b/16)])
  end
  -- Keep the bells in scratch ram, leaving extended ram for the voices.
  local start=0x4300
  chime_pos=start-0x8000
  memset(start,128,5400)
  for hz in all({587.33,880,1174.66}) do
    local pitch=hz/5512.5
    for i=0,3799 do
      local t=i*pitch
      local env=1-i/3800
      local bell=sin(t)+0.3*env*sin(t*2.01)
      local amp=42*min(1,i/24)*env*env*env
      poke(start+i,flr(peek(start+i)+amp*bell+0.5))
    end
    start+=800
  end
  -- The last eight used map rows hold one low, breathy "ha".
  -- Decode it after the two spoken lines while the cart data is intact.
  laugh_pos=22272
  local ha=0x8000+laugh_pos
  for i=0,1023 do
    local b=peek(11136+i)
    poke(ha+2*i,pcm[1+(b&15)],pcm[1+flr(b/16)])
  end
  -- Each "ha" drops lower. Only the last one trails into an echo.
  local function repeat_ha(offset,pitch,length,echo)
    local dest=ha+offset
    for i=0,length-1 do
      local t=i*pitch
      local v=0
      if t<2047 then
        local a,b=peek(ha+flr(t),2)
        v=a-128+(b-a)*(t%1)
      end
      if echo and i>=920 then v+=0.42*(peek(dest+i-920)-128) end
      v*=min(1,(length-1-i)/520)
      poke(dest+i,mid(0,flr(128.5+v),255))
    end
  end
  repeat_ha(2048,0.86,2384,false)
  repeat_ha(4432,0.75,3568,true)
end

function fall_laugh()
  chime_pending=false
  voice_pos=laugh_pos
  voice_end=laugh_pos+8000
  voice_delay=0
end

function start_intro()
  chime_pending=false
  voice_pos=0
  voice_end=0
  music(0,180)
end

function follow_the_light()
  voice_end=8192
  voice_delay=9
  voice_pos=0
end

function start_ending()
  music(-1,650)
  voice_delay=21
  voice_pos=8192
  voice_end=22272
end

-- Let the opening line finish if the monk reaches the first light early.
function play_audio()
  if voice_pos>=voice_end then
    if not chime_pending then return end
    chime_pending=false
    voice_pos=chime_pos
    voice_end=chime_pos+5400
    voice_delay=0
  end
  if voice_delay>0 then
    voice_delay-=1
    return
  end
  local count=min(voice_end-voice_pos,768-stat(108))
  if count>0 then
    serial(0x808,0x8000+voice_pos,count)
    voice_pos+=count
  end
end
