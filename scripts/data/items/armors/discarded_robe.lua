local item, super = Class("discarded_robe", true)

function item:init()
    super.init(self)
	
	--self.can_equip = TableUtils.merge(self.can_equip, {
        --fmarcy = false
    --})

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = "I mean, I'm a physical attacker, but...",
		fkanako = ""
    })
end

return item