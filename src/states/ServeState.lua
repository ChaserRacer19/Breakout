ServeState = Class{__includes = BaseState}

function ServeState:enter(params)
    self.paddle = params.paddle
    self.paddle.size = 2
    self.bricks = params.bricks
    self.health = params.health
    self.score = params.score
    self.highScores = params.highScores
    self.level = params.level

    self.lastBrickY = 0 
    for k, brick in pairs(self.bricks) do
        if brick.y>self.lastBrickY then
            self.lastBrickY = brick.y + 16 
        end
    end

    self.powerUp = PowerUp(self.lastBrickY)
    self.doPowerUp = params.doPowerUp

    if self.doPowerUp then
        self.powerUp.type = math.random(1,3)
    end

    for k, brick in pairs(self.bricks) do
        if brick.lock then
            self.powerUp.type = 4  
        end
    end

    

    self.ball = Ball{}
    self.ball.skin = math.random(7)
end

function ServeState:update(dt)
    self.paddle:update(dt)
    self.ball.x = self.paddle.x + (self.paddle.width/2) - (self.ball.width/2)
    self.ball.y = self.paddle.y - self.ball.height

    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        gStatemachine:change('play',{
            paddle = self.paddle,
            bricks = self.bricks,
            health = self.health,
            score = self.score,
            ball = self.ball,
            highScores = self.highScores,
            level = self.level,
            powerUp = self.powerUp,
            doPowerUp = self.doPowerUp
        })
    end

    if love.keyboard.wasPressed('escape') then
        love.event.quit()
    end
end

function ServeState:render()
    self.paddle:render()
    self.ball:render()

    if self.doPowerUp or self.powerUp.type == 4 then
        self.powerUp:render()
    end

    if self.powerUp.type == 4 then
        if self.hasKey then
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.draw(gTextures['main'],gFrames['powerUps'][self.powerUp.type],VIRTUAL_WIDTH - 116, 4 ,0,.5,.5)
        else
            love.graphics.setColor(40/255, 40/255, 40/255, 128/255)
            love.graphics.draw(gTextures['main'],gFrames['powerUps'][self.powerUp.type],VIRTUAL_WIDTH - 116, 4 ,0,.5,.5)
        end
    end

    love.graphics.setColor(1, 1, 1, 1)


    for k, bricks in pairs(self.bricks) do
        bricks:render()
    end

    renderScore(self.score)
    renderHealth(self.health)
    
    love.graphics.setFont(gFonts['large'])
    love.graphics.printf('Level ' .. tostring(self.level), 0, VIRTUAL_HEIGHT/2 -50 , VIRTUAL_WIDTH,'center')

    love.graphics.setFont(gFonts['medium'])
    love.graphics.printf('Press Enter to serve!', 0, VIRTUAL_HEIGHT / 2, VIRTUAL_WIDTH, 'center')

    --love.graphics.printf(tostring(self.doPowerUp), 0, VIRTUAL_HEIGHT - 50, VIRTUAL_WIDTH, 'center')
end