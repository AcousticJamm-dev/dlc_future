local item, super = Class("basic_cutlass", true)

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
