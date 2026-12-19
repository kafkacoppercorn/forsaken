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

-- Reveal white in an ordered 4x4 pattern over the finished scene.
function fade_to_white(amount)
  local order={15,5,13,7,14,4,12,6,11,1,9,3,10,0,8,2}
  local mask=0xffff
  for i=1,flr(amount*16) do
    mask=mask ^^ (1<<order[i])
  end
  fillp(mask|0x0.8)
  rectfill(0,0,127,127,7)
  fillp()
end
