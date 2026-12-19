-- Dither patterns for the opening title and the fall.
function make_mist()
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
