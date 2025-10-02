
function love.load()
    love.graphics.setBackgroundColor(0.21,0.67,0.97)
    bullet_image = love.graphics.newImage("Bullet.png")
    bullets = {}
    player = {x = 250,y = 250,width = 15,height = 15}
    monster = {x = 500,y = 500, width = 15,height = 15,direction_count = 0,direction = "Up",health = 10}
    direction_array = {"Up","Down","Left","Right"}
    
end

function love.update(delta)
    for i,v in ipairs(bullets) do
        v.x = v.x + (v.dx * delta)
        v.y = v.y + (v.dy * delta)
        if v.x >= monster.x and v.x <= (monster.x + monster.width) and v.y >= monster.y and v.y <= (monster.y + monster.height) then
            health = health - 1
        end

    end

    if love.keyboard.isDown("d") then
        player.x = player.x + 50 *delta
    end
    if love.keyboard.isDown("a") then
        player.x = player.x - 50 *delta
    end
    if love.keyboard.isDown("w") then
        player.y = player.y - 50 *delta
    end
    if love.keyboard.isDown("s") then
        player.y = player.y + 50 *delta
    end


    if monster.health >= 0 then
        if monster.direction == "Up" then
           monster.y = monster.y - (300 * delta)
           monster.direction_count = monster.direction_count + 1
        end
        if monster.direction == "Down" then
            monster.y = monster.y + (300 * delta)
            monster.direction_count = monster.direction_count + 1
        end
        if monster.direction == "Left" then
            monster.x = monster.x - (300 * delta)
            monster.direction_count = monster.direction_count + 1
        end
        if monster.direction == "Right" then
            monster.x = monster.x + (300 * delta)
            monster.direction_count = monster.direction_count + 1
        end


        if monster.direction_count >= 10 then

            

            monster.direction_count = 0
            monster.direction =  direction_array[math.random(1, 4)]
        end
    end


end

function love.mousepressed(x,y,button)
    if button == 1 then
        local startx = player.x + player.width / 2
        local starty = player.y + player.width / 2
        local mousex = x
        local mousey = y
        
        local angle = math.atan2((mousey-starty),(mousex-startx))

        local bulletDx = 100 * math.cos(angle)
        local bulletDy = 100 * math.sin(angle)
        table.insert(bullets,{x = startx,y = starty,dx = bulletDx,dy = bulletDy})
    end
end


function love.draw()
    love.graphics.setColor(1,1,1)
    for i,v in ipairs(bullets) do
        love.graphics.draw(bullet_image,v.x,v.y)
    end
    love.graphics.setColor(1,1,0.5)
    love.graphics.rectangle("fill",player.x,player.y,player.width,player.height)
    love.graphics.setColor(1,0.5,1)
    love.graphics.rectangle("fill",monster.x,monster.y,monster.width,monster.height)
end