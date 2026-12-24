print ("hello")
print ("1234 i declare a thumb war")

local game = "gta6"
local graphics = "good"
local music = "good"
local hackers = "no"
local studio = "rockstar"


--fullscreen!!!!
--never mind bybylocal starcat

--load starcat
--byebye nvm  function love.load()
--    starcat = love.graphics.newImage("starcat.png")
-----end

function love.keypressed(key)
    if key == "f11" then
        love.window.setFullscreen(not love.window.getFullscreen(), "desktop")
    end
end
local starcat

function love.draw()
    love.graphics.clear(0, 0, 0)
    love.graphics.setColor(1, 1, 1, 0.5)
    love.graphics.draw(starcat, 100, 100,0,0.7,0.7)
    love.graphics.setColor(1, 1, 1, 1)
end --!!!! finally




local gameWidth, gameHeight = 1280, 720
local scale, offsetX, offsetY
--local starcat
--starcat was just a placeholder name but i think i might actually call him starcat now lol

local function updatescale(width, height)
    scale = math.min(width / gameWidth, height / gameHeight)
    offsetX = math.floor((width - gameWidth * scale) / 2)
    offsetY = math.floor((height - gameHeight * scale)/2)
end

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    starcat = love.graphics.newImage("starcat.png")
                           updatescale(love.graphics.getDimensions())
                                           --goofy doodoo aah spacing 

                                           end
--ill just keep this here cause its funny.
                                           function love.resize(width, height)
                                            updatescale(width, height)
                                           end--!!!








                        


