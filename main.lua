print ("hello")
print ("1234 i declare a thumb war")

--local game = gta6

local graphics = good
local music = good
local hackers = no

--load starcat
function love.load()
starcat = love.graphics.newImage("starcat.png")
end

function love.draw()


--fullscreen!!!!
   love.graphics.draw (starcat, 100, 100)
end
function love.keypressed(key)
    if key == "f11" then
        love.window.setFullscreen(not love.window.getFullscreen())
    end
    end