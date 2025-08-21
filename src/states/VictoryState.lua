VictoryState = Class{__includes = BaseState}

function VictoryState:enter(params)
    self.level = params.level
    self.paddle = params.paddle
    self.ball = params.ball
    self.score = params.score
    self.health = params.health
    self.highScores = params.highScores

end

function VictoryState:update()
    self.ball.x = self.paddle.x + (self.paddle.width/2) - (self.ball.width/2)
    self.ball.y = self.paddle.y - self.ball.height

    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        gStatemachine:change('serve',{
            level = self.level + 1,
            bricks = LevelMaker.creatMap(self.level +1),
            paddle = self.paddle,
            health = self.health,
            highScores = self.highScores,
            score = self.score,
            doPowerUp = math.random(1, 2) == 1 and true or false
        })
    end
end

function VictoryState:render()
    self.paddle:render()
    self.ball:render()

    renderHealth(self.health)
    renderScore(self.score)

    love.graphics.setFont(gFonts['large'])
    love.graphics.printf("Level " .. tostring(self.level) .. " completed!",
        0, VIRTUAL_HEIGHT / 4, VIRTUAL_WIDTH, 'center')
        love.graphics.setFont(gFonts['medium'])
        love.graphics.printf('Press Enter to continue', 0, VIRTUAL_HEIGHT / 2,
            VIRTUAL_WIDTH, 'center')
end