--Metronome
require("keys")

local bpm  = 150
local hz = 2000
local length  = 150
 
function run()
    while keys:getkey() ~= KEY.SET do 
        beep(1, length, hz)
        task.yield((60/bpm*1000)-length/10) 
    end
end

function draw()
    display.clear()
    display.print(bpm, 0, 0,FONT.LARGE)
 end

function main()
    keys:start()
    menu.block(true)
    draw()
    while menu.visible do
        local key = keys:getkey()
        if key == KEY.SET then
            run()
        elseif key == KEY.MENU then
            break
        elseif key == KEY.LEFT then
             bpm= bpm-05 
             draw()
        elseif key == KEY.RIGHT then
             bpm= bpm+05 
             draw()
        end
        task.yield(50)
    end 
    menu.block(false)
    keys:stop()
end

main()


















