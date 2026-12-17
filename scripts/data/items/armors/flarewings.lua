local item, super = Class("flarewings", true)

function item:init()
    super.init(self)
	
	self.can_equip = TableUtils.merge(self.can_equip, {
        fmarcy = false
    })

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = "...Metal and heat don't mix.",
		fkanako = ""
    })
end

return item