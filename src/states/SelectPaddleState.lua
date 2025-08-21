SelectPaddleState = Class{__includes = BaseState}

function SelectPaddleState:enter(params)
    self.paddle = params.paddle
    self.bricks = params.bricks
    self.health = params.health
    self.score = params.score
    self.highScores = params.highScores
    self.level = params.level
    self.doPowerUp = params.doPowerUp

    self.skin = 1 
end

function SelectPaddleState:update(dt)
    if love.keyboard.wasPressed('d') then
        if self.skin < 4 then
            gSounds['select']:play()
            self.skin = self.skin + 1
        else
            gSounds['no-select']:play()
        end
    elseif  love.keyboard.wasPressed('a') then
        if self.skin > 1 then
            gSounds['select']:play()
            self.skin = self.skin - 1
        else
            gSounds['no-select']:play()
        end
    end

    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        gSounds['confirm']:play()
        gStatemachine:change('serve',{
            paddle = Paddle(self.skin),
            bricks = self.bricks,
            health = self.health,
            score = self.score,
            highScores = self.highScores,
            level = self.level,
            doPowerUp = self.doPowerUp
        })
    end
end

function SelectPaddleState:render()
    -- instructions
    love.graphics.setFont(gFonts['medium'])
    love.graphics.printf("Select your paddle with left and right!", 0, VIRTUAL_HEIGHT / 4,
        VIRTUAL_WIDTH, 'center')
    love.graphics.setFont(gFonts['small'])
    love.graphics.printf("(Press Enter to continue!)", 0, VIRTUAL_HEIGHT / 3,
        VIRTUAL_WIDTH, 'center')
    
    if self.skin > 1 then
        love.graphics.draw(gTextures['arrows'],gFrames['arrows'][1],VIRTUAL_WIDTH/2 - 100,VIRTUAL_HEIGHT - VIRTUAL_HEIGHT/3 - 5)
    else
        love.graphics.setColor(40/255, 40/255, 40/255, 128/255)
        love.graphics.draw(gTextures['arrows'],gFrames['arrows'][1],VIRTUAL_WIDTH/2 - 100,VIRTUAL_HEIGHT - VIRTUAL_HEIGHT/3 -5)
    end

    love.graphics.setColor(1, 1, 1, 1)

    if self.skin < 4 then
        love.graphics.draw(gTextures['arrows'],gFrames['arrows'][2],VIRTUAL_WIDTH/2 + 100 - 24,VIRTUAL_HEIGHT - VIRTUAL_HEIGHT/3 - 5)
    else
        love.graphics.setColor(40/255, 40/255, 40/255, 128/255)
        love.graphics.draw(gTextures['arrows'],gFrames['arrows'][2],VIRTUAL_WIDTH/2 + 100 - 24,VIRTUAL_HEIGHT - VIRTUAL_HEIGHT/3 - 5)
    end

    
    love.graphics.setColor(1, 1, 1, 1)

    -- draw the paddle itself, based on which we have selected
    love.graphics.draw(gTextures['main'], gFrames['paddles'][2 + 4 * (self.skin - 1)],
        VIRTUAL_WIDTH / 2 - 32, VIRTUAL_HEIGHT - VIRTUAL_HEIGHT / 3)
end