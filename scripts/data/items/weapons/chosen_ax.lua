local item, super = Class("chosen_ax", true)

function item:init()
    super.init(self)

    self.reactions = TableUtils.merge(self.reactions, {
		fkanako = ""
    })

	--self.reactions["jamm"] = {
		--jamm = "",
		--fmarcy = ""
	--}
end

return item
