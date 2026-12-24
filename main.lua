local frames
local currentFrame = 1
local frameTimer = 0
local frameDuration = 0.5
minigame = 1
--CODE CLEANUP TIME


if minigame == "maze" then

local function loadMazeFrames()
    if frames then
        return
    end

    -- nearest filtering keeps the scaled sprite crispy crisp.
    love.graphics.setDefaultFilter("nearest", "nearest")
    frames = {
        love.graphics.newImage("assets/mazecat1.png"),
        love.graphics.newImage("assets/mazecat2.png")
    }
end

function love.load()
    if minigame == "maze" then
        loadMazeFrames()
    end
end

-- advance frames on the game loop instead of blocking it with a wait loop.
function love.update(dt)
    if minigame ~= "maze" then
        return
    end

    loadMazeFrames()
    frameTimer = frameTimer + dt

    while frameTimer >= frameDuration do
        frameTimer = frameTimer - frameDuration
        currentFrame = currentFrame % #frames + 1
    end
end

-- F11 toggles between windowed and desktop fullscreen.
function love.keypressed(key)
    if key == "f11" then
        love.window.setFullscreen(not love.window.getFullscreen(), "desktop")
    end
end

function love.draw()
    love.graphics.clear(0, 0, 0)
    if minigame ~= "maze" then
        love.graphics.setColor(1, 1, 1, 1)
        return
    end

    loadMazeFrames()
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(frames[currentFrame], 100, 100, 0, 0.7, 0.7)
    love.graphics.setColor(1, 1, 1, 1)
end
else
    love.graphics.setColor(1, 1, 1, 0)
end