local item, super = Class("flowerbrace", true)

function item:init()
    super.init(self)
	
	--self.can_equip = TableUtils.merge(self.can_equip, {
        --fmarcy = false
    --})

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = "I... can't accept it.",
		fkanako = "Must be nostalgic, huh...?"
    })
end

return item