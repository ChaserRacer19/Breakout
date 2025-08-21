PowerUp = Class{}

function PowerUp:init(lastBrickY)

    self.lastBrickY = lastBrickY

    self.x = math.random(8,VIRTUAL_WIDTH-8-16)
    self.y = math.random(self.lastBrickY, VIRTUAL_HEIGHT - 100)

    self.width = 16
    self.height = 16

    self.inPlay = true

    self.type = 3
end

function PowerUp:render()
    if self.inPlay then
        love.graphics.draw(gTextures['main'],gFrames['powerUps'][self.type],self.x,self.y)
    end
end