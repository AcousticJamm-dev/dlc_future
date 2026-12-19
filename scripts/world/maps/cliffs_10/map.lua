local Chase10, super = Class(Map)

function Chase10:onEnter()
	super.onEnter(self)

	Game.world.map:getTileLayer("Tile Layer 3").visible = false
	Game.world.map:getTileLayer("Tile Layer 4").visible = false
end

return Chase10
