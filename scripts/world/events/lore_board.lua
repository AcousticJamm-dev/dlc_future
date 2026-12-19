local LoreBoard, super = Class(Event)

function LoreBoard:init(data)
    super.init(self, data.x, data.y, { data.width, data.height })

    self:setOrigin(0.5, 1)
    self:setSprite("world/cutscenes/cliffs/lore_board")

    self.solid = true
end

function LoreBoard:onInteract()
    Game.world:startCutscene(function(cutscene)
        cutscene:text("* It's the Lore Board's cousin,[wait:5] the Lore Board 2.")
        cutscene:text("* (You feel like a Lore Board 3 is on its way.)")
        cutscene:text("* (...Not here.[wait:10] Just somewhere.)")
    end)
end

return LoreBoard
