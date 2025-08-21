Ball = Class{}

function Ball:init(skin)

    self.width = 8
    self.height = 8

    self.dx = 0
    self.dy = 0

    self.skin = skin
end

function Ball:collides(target)
    if self.x < target.x + target.width and self.x+self.width > target.x then
        if self.y < target.y + target.height and self.y+self.height > target.y then
            return true
        end
    end

    return false
end

function Ball:reset()
    self.x = VIRTUAL_WIDTH / 2 - 2
    self.y = VIRTUAL_HEIGHT / 2 - 2
    self.dx = 0
    self.dy = 0
end

function Ball:update(dt)
    if self.x+self.width >= VIRTUAL_WIDTH then
        self.dx = -self.dx
        self.x = VIRTUAL_WIDTH-self.width
        gSounds['wall_hit']:play()
    end

    if self.x <= 0 then
        self.dx = -self.dx
        self.x = 0
        gSounds['wall_hit']:play()

    end



    if self.y <= 0 then
        self.y = 0
        self.dy = -self.dy
        gSounds['wall_hit']:play()

    end


    self.x = self.x + self.dx*dt
    self.y = self.y + self.dy*dt
end

function Ball:render()
    love.graphics.draw(gTextures['main'],gFrames['balls'][self.skin], self.x,self.y)
end