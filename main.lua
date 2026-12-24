minigame = "maze"

-- the cat's tiny animation slideshow.
local frames
local currentFrame = 1
local frameTimer = 0
local frameDuration = 0.5

-- these are where the cat is and where the cat is going.
local x, y = 100, 100
local startX, startY = x, y
local targetX, targetY = x, y
local moveElapsed = 0
local moveDuration = 0.2
local spriteScale = 0.7
local moving = false

local function loadMazeFrames()
    if frames then
        return
    end

    -- load the pictures once; PNGs every frame would be chaos.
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

function love.update(dt)
    if minigame ~= "maze" then
        return
    end

    loadMazeFrames()

    -- flip the cat picture every half-second. Fancy animation technology.
    frameTimer = frameTimer + dt

    while frameTimer >= frameDuration do
        frameTimer = frameTimer - frameDuration
        currentFrame = currentFrame % #frames + 1
    end

    if moving then
        moveElapsed = math.min(moveElapsed + dt, moveDuration)
        local progress = moveElapsed / moveDuration
        local easeOut = 1 - (1 - progress) ^ 2

        -- sart zoomy, end gentle: the cat has excellent brakes.
        x = startX + (targetX - startX) * easeOut
        y = startY + (targetY - startY) * easeOut

        if progress >= 1 then
            x, y = targetX, targetY
            moving = false
        end
    end
end
--you know, the longe i code this the more i feel like it isnt worth it but i have to get to 120 hours to get that pc!!! am i right guys!!!! yay!
--any ways, it is 24/12/26 and ima round up for today.. good progress so far, first minigame done. i still have more but i can do it, i know i can.
function love.keypressed(key, scancode, isrepeat)
    if isrepeat then
        -- ignore the keyboard's auto-repeat spamdw.
        return
    end

    if key == "f11" then
        love.window.setFullscreen(not love.window.getFullscreen(), "desktop")
        return
    end

    if minigame ~= "maze" or moving then
        return
    end

    loadMazeFrames()

    -- each arrow moves one on-screen cat-sized step.
    local dx, dy = 0, 0
    if key == "left" then
        dx = -frames[currentFrame]:getWidth() * spriteScale
    elseif key == "right" then
        dx = frames[currentFrame]:getWidth() * spriteScale
    elseif key == "up" then
        dy = -frames[currentFrame]:getHeight() * spriteScale
    elseif key == "down" then
        dy = frames[currentFrame]:getHeight() * spriteScale
    else
        -- not an arrow? the cat stays put. sensible cat.
        return
    end

    startX, startY = x, y
    targetX, targetY = x + dx, y + dy
    moveElapsed = 0
    moving = true
end

function love.draw()
    -- black void background. very dramatic.
    love.graphics.clear(0, 0, 0)

    if minigame ~= "maze" then
        return
    end

    loadMazeFrames()
    love.graphics.setColor(1, 1, 1, 1)
    -- sme scale used for calculating the movement step...... matching is cool.
    love.graphics.draw(frames[currentFrame], x, y, 0, spriteScale, spriteScale)
end



