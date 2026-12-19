function load_voices()
  -- expand the two voices before building the map and textures
  local pcm={2,29,54,75,93,108,119,125,128,132,140,152,169,191,218,249}
  for i=0,11135 do
    local b=peek(i)
    poke(0x8000+i*2,pcm[1+(b&15)],pcm[1+flr(b/16)])
  end
end

function start_intro()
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

-- unsigned 8-bit voice, 5512.5 hz, independent of music
function speak()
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
