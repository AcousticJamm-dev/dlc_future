local item, super = Class("starfood", true)

function item:init()
    super.init(self)

    -- Best
    self.reactions_1 = TableUtils.merge(self.reactions_1, {
		fmarcy = {
			fmarcy = "This is... actually really good."
		}
    })
	
    -- Good
    self.reactions_2 = TableUtils.merge(self.reactions_2, {
		fmarcy = {
			fmarcy = "Pretty good."
		}
    })
	
    -- Okay
    self.reactions_3 = TableUtils.merge(self.reactions_3, {
		fmarcy = {
			fmarcy = "Had better..."
		}
    })
	
    -- Bad (should never happen in Dark Future but okay)
    self.reactions_4 = TableUtils.merge(self.reactions_4, {
		fmarcy = {
			fmarcy = "...Is this some sort of joke?"
		}
    })

	--self.reactions["jamm"] = {
		--jamm = "Well, I'm on my way to YouTube. Don't wait up.",
		--fmarcy = "Dad..."
	--}
end

return item