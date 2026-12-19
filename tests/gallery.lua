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

-- fixed copy of the high gallery, independent of production layout
_init()
local key,previous,peak=nil,nil,0
btn=function(i) return key==i end
btnp=function(i) return key==i and previous!=i end

local function play(button,frames,name)
  for i=1,frames do
    flip()
    previous,key=key,button
    _update()
    _draw()
    peak=max(peak,stat(1))
  end
  printh("scene "..name.." "..peak)
  extcmd("screen")
  peak=0
end

play(nil,1,"entrance")
play(2,16,"ramp")
play(2,12,"mid_step")
play(2,12,"landing")
play(1,5,"mid_turn")
play(1,4,"junction")
play(1,9,"overlook")
play(2,24,"descent")
play(4,1,"reset")
play(2,56,"blocked")
printh("replay complete")
_init=nil
_update=nil
_draw=nil
