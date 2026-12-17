local item, super = Class("sharp_rock", true)

function item:init()
    super.init(self)

    -- Character reactions
    self.hurt_values = TableUtils.merge(self.hurt_values, {
		fmarcy = 2000
    })

	--self.reactions["jamm"] = {
		--jamm = "Well, I'm on my way to YouTube. Don't wait up.",
		--fmarcy = "Dad..."
	--}
end

return item