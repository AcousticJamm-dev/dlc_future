local item, super = Class("chainmail", true)

function item:init()
    super.init(self)

	--self.can_equip = TableUtils.merge(self.can_equip, {
        --fmarcy = false
    --})

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = "Not a good idea to respond.",
        fkanako = ""
    })
end

return item