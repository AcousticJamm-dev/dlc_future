local item, super = Class("surpriseshake", true)

function item:init()
    super.init(self)

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = {
			fmarcy = "Not bad, actually."
		}
    })

    -- Character reactions (bad)
    self.reactions_bad = TableUtils.merge(self.reactions_bad, {
		fmarcy = {
			fmarcy = "...Tastes like rations."
		}
    })

	--self.reactions["jamm"] = {
		--jamm = "Well, I'm on my way to YouTube. Don't wait up.",
		--fmarcy = "Dad..."
	--}
end

return item