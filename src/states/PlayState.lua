PlayState = Class{__includes = BaseState}

function PlayState:enter(params)
    self.paddle = params.paddle
    self.balls = {}

    table.insert(self.balls,params.ball)

    self.bricks = params.bricks
    self.score = params.score
    self.health = params.health
    self.highScores = params.highScores
    self.level = params.level

    self.doPowerUp = params.doPowerUp
    self.powerUp = params.powerUp
        
    if self.powerUp.type == 4 then
        self.hasKey = false
    end
    
    self.balls[1].dx = math.random(-200,200)
    self.balls[1].dy = math.random(-50,-60)

    self.paused = false


end

function PlayState:update(dt)
    if self.paused then
        if love.keyboard.wasPressed('space') then
            self.paused = false
            gSounds['pause']:play()
        else
            return
        end
    elseif love.keyboard.wasPressed('space') then
        self.paused = true
        gSounds['pause']:play()
        return
    end

    if love.keyboard.wasPressed('return') then
        gStatemachine:change('victory', {
            level = self.level,
            paddle = self.paddle,
            health = self.health,
            score = self.score,
            ball = self.balls[1],
            highScores = self.highScores
        })
    end

    self.paddle:update(dt)

    for b, ball in pairs(self.balls) do

        ball:update(dt)

        if ball:collides(self.paddle) then

            ball.y = self.paddle.y - 8
            ball.dy = -ball.dy


            if ball.x+(ball.width/2) < self.paddle.x + (self.paddle.width/2) and self.paddle.dx < 0 then

                ball.dx = -50 + -(8*(self.paddle.x + self.paddle.width/2 - (ball.x +ball.width/2)))

            elseif ball.x+(ball.width/2) > self.paddle.x + (self.paddle.width/2) and self.paddle.dx > 0 then

                ball.dx = 50 + (8*math.abs(self.paddle.x + self.paddle.width/2 - (ball.x +ball.width/2)))

            end
                
            gSounds['paddle_hit']:play()
        end

        for k, brick in pairs(self.bricks) do

            if brick.inPlay and ball:collides(brick) then
        
                self.score = self.score + (brick.color * 25 + brick.tier * 200)

               if brick.lock == false then
                    brick:hit()
               elseif self.hasKey then
                    brick.lock=false
               end

                

                if self:checkVictory() then
                    gSounds['vicotry']:play()

                    gStatemachine:change('victory', {
                        level = self.level,
                        paddle = self.paddle,
                        health = self.health,
                        score = self.score,
                        ball = self.balls[1],
                        highScores = self.highScores
                    })
                end

                if ball.x + 2 < brick.x and ball.dx > 0 then

                    ball.dx = -ball.dx
                    ball.x = brick.x-ball.width

                elseif ball.x + 6 > brick.x+brick.width and ball.dx < 0 then

                    ball.dx = -ball.dx
                    ball.x = brick.x+brick.width

                elseif ball.y <  brick.y then

                    ball.dy = -ball.dy
                    ball.y = brick.y - ball.height
                    
                else
                    ball.dy = -ball.dy
                    ball.y = brick.y + brick.height
                end

                ball.dy = ball.dy * 1.02

                break
            end
        end
    
        if self.doPowerUp or self.powerUp.type == 4 then
            if ball:collides(self.powerUp) and self.powerUp.inPlay == true then
                self.powerUp.inPlay = false
                self.doPowerUp = false
                if self.powerUp.type == 3 then
                    table.insert(self.balls,Ball{})
                    self.balls[2].skin = math.random(7)
                    self.balls[2].x = self.powerUp.x + (self.powerUp.width/2)
                    self.balls[2].y = self.powerUp.y + (self.powerUp.width/2)
                    self.balls[2].dx = math.random(-200,200)
                    self.balls[2].dy = math.random(-50,-60)
                elseif self.powerUp.type == 1 then
                    if self.paddle.size > 1 then
                        self.paddle.size = self.paddle.size - 1
                    end
                elseif self.powerUp.type == 2 then
                    if self.paddle.size < 4 then
                        self.paddle.size = self.paddle.size + 1 
                    end
                elseif self.powerUp.type == 4 then
                    self.hasKey = true
                end

            end
        end

        if ball.y >= VIRTUAL_HEIGHT then
            gSounds['hurt']:play()
            self.health=self.health-1

            if self.health == 0 then
                gStatemachine:change('gameover',{
                    score = self.score,
                    highScores = self.highScores
                })
            elseif #self.balls == 1 then
                gStatemachine:change('serve',{
                    paddle = self.paddle,
                    bricks = self.bricks,
                    health = self.health,
                    score = self.score,
                    highScores = self.highScores,
                    level = self.level,
                    doPowerUp = self.doPowerUp
                })
            else 
                table.remove(self.balls,b)
            end
        end
    end

    for k, brick in pairs(self.bricks) do
        brick:update(dt)
    end
 

    if love.keyboard.wasPressed('escape') then
        love.event.quit()
    end
end



function PlayState:render()


    self.paddle:render()
    for b, ball in pairs(self.balls) do
        ball:render()
    end

    if self.doPowerUp or self.powerUp.type == 4 then
        self.powerUp:render()
    end
    renderScore(self.score)
    renderHealth(self.health)

    if self.powerUp.type == 4 then
        if self.hasKey then
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.draw(gTextures['main'],gFrames['powerUps'][self.powerUp.type],VIRTUAL_WIDTH - 116, 4 ,0,.5,.5)
        else
            love.graphics.setColor(40/255, 40/255, 40/255, 128/255)
            love.graphics.draw(gTextures['main'],gFrames['powerUps'][self.powerUp.type],VIRTUAL_WIDTH - 116, 4,0,.5,.5)
        end
    end

    love.graphics.setColor(1, 1, 1, 1)
    
    for k, brick in pairs(self.bricks) do
        brick:render()
    end

    for k, brick in pairs(self.bricks) do
        brick:renderParticles()
    end

    --love.graphics.printf(tostring(self.hasKey), 0, VIRTUAL_HEIGHT - 20, VIRTUAL_WIDTH, 'center')


    if self.paused then
        love.graphics.setFont(gFonts['large'])
        love.graphics.printf("PAUSED",0,VIRTUAL_HEIGHT/2-16,VIRTUAL_WIDTH,'center')
    end
end

function PlayState:checkVictory()
    for k, brick in pairs(self.bricks) do
        if brick.inPlay then
            return false
        end
    end

    return true
end