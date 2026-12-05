-- Snake Game
-- v0.0.0 a working snake game for magic lantern lua

-- Global Variables
-- Constant configuration
local BLOCK_SIZE = 20  -- How big each body segment of the snake is

-- An array to hold the snake cordanates
local snake = {}

-- How big the game area is
local blocksHeight
local blocksWidth

local function setup()
    -- Clear display and disable magic lantern
    menu.block = true
    console.hide()
    display.clear()

    -- Get the actual hight and witch
    local screenWidth = display.width
    local screenHeight = display.height

    -- Calculate how big the game area is
    blocksHeight = math.floor( screenHeight/BLOCK_SIZE )
    blocksWidth = math.floor(screenWidth/BLOCK_SIZE)

    -- Get the Y value of where it starts
    local startY = math.floor(blocksHeight/2)
    local startX = 3

    -- Put the position of the starting snake to the table
    snake = {
        {startX, startY},
        {startX-1, startY},
        {startX-2, starty}
    }
end

local function main()
    setup() -- Make sure everything is configured correctly and ready to go
end

main()