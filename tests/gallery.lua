-- cathedral walkthrough, one frame per controller sample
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
play(2,24,"tunnel")
play(2,16,"threshold")
play(2,24,"nave")
play(5,11,"vault")
play(1,18,"vanished")
play(0,18,"return_view")
play(1,5,"mid_turn")
play(1,4,"junction")
play(5,11,"level")
play(2,44,"mid_step")
play(2,20,"landing")
play(2,24,"blocked")
play(1,18,"overlook")
play(2,48,"descent")
play(4,1,"reset")
play(2,176,"rose")
play(2,72,"altar")
printh("replay complete")
_init=nil
_update=nil
_draw=nil
