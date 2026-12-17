local item, super = Class("calypso_tea", true)

function item:init()
    super.init(self)
	
	self.heal_amounts = TableUtils.merge(self.heal_amounts, {
		["fmarcy"] = 20
	})

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = "It tastes like... water."
    })
	
    if Game:getFlag("emerald_seas_completed") then
		self.reactions["fmarcy"] = {
			fmarcy = "Oh. Her. Right.",
			jamm = "Am... I missing something?"
		}
	end
end

return item