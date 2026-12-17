local item, super = Class("bshotbowtie", true)

function item:init()
    super.init(self)

	self.can_equip = TableUtils.merge(self.can_equip, {
    })

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = "At least I can look nice at the end.",
        fkanako = ""
    })
end

return item