LevelMaker = Class{} 

SOLID = 1
ALRERNATE = 2
SKIP = 3
NONE = 4



function LevelMaker.creatMap(level)
    local bricks = {}

    local numRows = math.random(1,5)

    local numCols = math.random(7,13)
    numCols = numCols % 2 == 0 and (numCols +1) or numCols

    local highestTier = math.min(3,math.floor(level / 5))
    local highestColor = math.min(5,level % 5 + 3 )

    local generatedLock = false

    local makeLock = false

    local numBricks = numRows*numCols

    for y = 1, numRows do
        local skipPattern = math.random(1,2) == 2 and true or false

        local alternatePattern = math.random(1,2) == 1 and true or false

        local alteranteColor1 = math.random(1,highestColor)
        local alteranteColor2 = math.random(1,highestColor)
        local alternateTier1 = math.random(0,highestTier)
        local alternateTier2 = math.random(0,highestTier)

        local skipFlag = math.random(2) == 1 and true or false

        local alternateFlag = math.random(2) == 1 and true or false

        local solidColor = math.random(1,highestColor)
        local solidTier = math.random(0,highestTier)


        for x = 1, numCols do

            if skipPattern and skipFlag then

                skipFlag = not skipFlag

                goto continue
            else
                skipFlag = not skipFlag
            end


            b = Brick((x-1)*32+8+(13-numCols)*16,y*16)

            if math.random(1,numBricks*1.5) == 1 then
                makeLock = true
            end

            if generatedLock == false and makeLock == true then
                b.lock = true
                generatedLock = true
            end

            if alternatePattern and alternateFlag then
                b.color = alteranteColor1
                b.tier = alternateTier1
                alternateFlag = not alternateFlag
            else
                b.color = alteranteColor2
                b.tier = alternateTier2
                alternateFlag = not alternateFlag
            end

            if not alternatePattern then
                b.color = solidColor
                b.tier = solidTier
            end
            

            

            table.insert(bricks, b)

            ::continue::
        end
    end

    if #bricks == 0 then
        return self.creatMap(level)
    else
        return bricks
    end
end