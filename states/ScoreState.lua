ScoreState = Class{__includes = BaseState}

function ScoreState:enter(params)
    self.score = params.score
end

function ScoreState:update(dt)
    if love.keyboard.wasPressed('enter') or love.keyboard.wasPressed('return') then
        gStateMachine:change('countdown')
    end
end

function drawMedal(cx, cy, score)
    if score <= 0 then 
        return
    end
    local img = score >= 10 and gTextures['gold'] or score >= 5 and gTextures['silver'] or gTextures['bronze']
    local label = score >= 10 and 'GOLD' or score >= 5 and 'SILVER' or 'BRONZE'
    local w, h = img:getDimensions()
    local scale = 0.05
    love.graphics.draw(img, cx - (w * scale) / 2, cy - (h * scale) / 2, 0, scale, scale)
    love.graphics.printf(label, cx - 50, cy + (h * scale) / 2 + 4, 100, 'center')
    love.graphics.setFont(smallFont)
    love.graphics.setColor(1, 1, 1, 1)
end

function ScoreState:render()
    love.graphics.setFont(flappyFont)
    love.graphics.printf('Oof! You lost!', 0, 30, VIRTUAL_WIDTH, 'center')
    drawMedal(VIRTUAL_WIDTH / 2, 100, self.score)
    love.graphics.setFont(mediumFont)
    love.graphics.printf('Score: ' .. tostring(self.score), 0, 155, VIRTUAL_WIDTH, 'center')
    love.graphics.printf('Press Enter to Play Again!', 0, 180, VIRTUAL_WIDTH, 'center')
end