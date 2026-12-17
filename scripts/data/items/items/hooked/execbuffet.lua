local item, super = Class("execbuffet", true)

function item:init()
    super.init(self)

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
		fmarcy = {
			fmarcy = "Never liked the fancy shit...",
			jamm = "Et tu, Marcy?"
		},
		fkanako = "Noelle, DO NOT say it." -- she's about the caviar line
    })
	
	--self.reactions["jamm"] = {
		--jamm = "Well, I'm on my way to YouTube. Don't wait up.",
		--fmarcy = "Dad..."
	--}
end

return item