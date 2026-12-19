local DeadMap, super = Class(Map)

function DeadMap:init(world, data)
	super.init(self, world, data)

	if not Game:getFlag("future_chase_done") then
		self.music = "creepychase"
	end
end

function DeadMap:onEnter()
	super.onEnter(self)

	if not Game:getFlag("future_chase_done") then
		for _, follower in ipairs(Game.world.followers) do
			follower:remove()
		end

		self:getEvent(13):setActor(Game:getFlag("future_variable"))
		self:getEvent(16):setActor(Mod:getVariableFuture(Game.party[3].id))
	end
end

return DeadMap
