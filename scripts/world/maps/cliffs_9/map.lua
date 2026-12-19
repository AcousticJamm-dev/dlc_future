local DeadMap, super = Class(Map)

function DeadMap:onEnter()
	super.onEnter(self)

	if Game.mapbackground == nil or Game.mapbackground:isRemoved() then
		Game.mapbackground = GonerBackground()
		Game.stage:addChild(Game.mapbackground)
		Game.mapbackground:setLayer(Game.world.layer - 1)
	end

	if self:getEvent(19) then
		self:getEvent(19).sprite.color = COLORS.black
	end
end

return DeadMap
