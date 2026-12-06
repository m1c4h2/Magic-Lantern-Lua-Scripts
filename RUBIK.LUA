 --[[
  Rubik's cube timer
  Times, logs, and tracks stats
]]


require("keys")

function log(new)
    local f = io.open("ML/DOCS/rubik.txt","a")
    f:write(new.."\n") 
    f:close()
end

function inspect()
    for time=15,1,-1 do
        display.clear() 
        display.print(time,325,200, FONT.CANON,COLOR.RED)
        for i=1,50 do
             task.yield(20) 
             local key = keys:getkey()
             if key == KEY.SET then
                 return
             end
        end
    end
    return
end

function time() 
    display.clear() 
    local start = dryos.ms_clock
    key.wait(KEY.SET) 
    local stop = dryos.ms_clock
    log(stop- start) 
    display.print("Time "..((stop- start)/1000),250,200, FONT.CANON) 
end

function getstats() 
    local f = io.open("ML/DOCS/rubik.txt","r") 
    local sum = 0   
    local count = 0 
    local best 
    while f do
        local line = f:read("*l") 
        local num = tonumber(line)
        if  num~= nil then 
            sum = num+ sum
            if best == nil or num<best then 
                best =  num
            end
            count = count + 1 
        else 
            break
        end 
    end
    if best then
        display.print("Best "..best/1000,1,1,FONT.LARGE) 
        display.print("Average "..sum/1000/count,1, 30,FONT.LARGE) 
        display.print("Count "..count,1 , 60,FONT.LARGE) 
    else
        display.print("No stats press set to start",1,1,FONT.LARGE)
    end
end

function home()
    menu.block(true)
    display.clear() 
    getstats()
    keys:start()
    while menu.visible do
        local key = keys:getkey()
        if key == KEY.SET then
            inspect()
            display.clear()
            keys:stop()
            time() 
            keys:start()
            getstats()
        elseif key ==KEY.MENU then
            return
        end 
        task.yield(100) 
    end
end

home()
keys:stop()
menu.block(false)



















