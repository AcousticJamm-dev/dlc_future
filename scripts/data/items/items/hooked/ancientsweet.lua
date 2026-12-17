local item, super = Class("ancientsweet", true)

function item:init()
    super.init(self)

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = {
			fmarcy = "...Are you trying to poison me?",
			jamm = "What makes you think that?"
		},
		fkanako = "Is it expired??"
    })

	--self.reactions["jamm"] = {
		--jamm = "Well, I'm on my way to YouTube. Don't wait up.",
		--fmarcy = "Dad..."
	--}
end

return item