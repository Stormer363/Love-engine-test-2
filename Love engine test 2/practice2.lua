
function love.load()
    dice_roll = 0
    dice_images = {love.graphics.newImage("Dice1.png"),love.graphics.newImage("Dice2.png"),love.graphics.newImage("Dice3.png"),love.graphics.newImage("Dice4.png"),love.graphics.newImage("Dice5.png"),love.graphics.newImage("Dice6.png")}    
end

function love.update(delta)

end

function love.keypressed(key)
    print(key)
    if key == "space" then
        math.randomseed(os.time()); math.random(); math.random(); math.random();
        dice_roll =math.random(0,#dice_images)
    end
end


function love.draw()
    if dice_roll > 0 then
        love.graphics.draw(dice_images[dice_roll],0,0)
    end
end