local item, super = Class("dogwidow", true)

function item:init()
    super.init(self)

    --self.can_equip = TableUtils.merge(self.can_equip, {
        --fmarcy = false
    --})

    -- Character reactions
    self.reactions = TableUtils.merge(self.reactions, {
        fmarcy = "Must be quite the relic...",
        fkanako = ""
    })
end

return item
