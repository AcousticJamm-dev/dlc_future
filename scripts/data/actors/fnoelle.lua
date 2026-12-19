local actor, super = Class(Actor, "fnoelle")

function actor:init()
    super.init(self)

    -- Display name (optional)
    self.name = "Future Noelle"

    -- Width and height for this actor, used to determine its center
    self.width = 25
    self.height = 50

    -- Hitbox for this actor in the overworld (optional, uses width and height by default)
    self.hitbox = { 5, 44, 14, 8 }

    -- Color for this actor used in outline areas (optional, defaults to red)
    self.color = { 0, 1, 1 }

    -- Path to this actor's sprites (defaults to "")
    self.path = "party/future_noelle/dark"
    -- This actor's default sprite or animation, relative to the path (defaults to "")
    self.default = "walk"

    -- Sound to play when this actor speaks (optional)
    self.voice = "noelle" -- Temporary
    -- Path to this actor's portrait for dialogue (optional)
    self.portrait_path = "face/fnoelle"
    -- Offset position for this actor's portrait (optional)
    self.portrait_offset = { -19, -3 }

    -- Whether this actor as a follower will blush when close to the player
    self.can_blush = false

    -- Table of sprite animations
    self.animations = {
        -- Battle animations
        ["battle/idle"]           = { "battle/idle", 1 / 6, true },

        ["battle/attack"]         = { "battle/spell", 1 / 15, false, next = "battle/idle" },
        ["battle/spell"]          = { "battle/spell", 1 / 15, false, next = "battle/idle" },
        ["battle/spare"]          = { "battle/spell", 1 / 15, false, next = "battle/idle" },

        ["battle/spell_ready"]    = { "battle/spellready", 0.2, true },
        ["battle/defend_ready"]   = { "battle/defend", 1 / 15, false },

        ["battle/hurt"]           = { "battle/hurt", 1 / 15, false, temp = true, duration = 0.5 },
        ["battle/defeat"]         = { "battle/defeat", 1 / 15, false },
        ["battle/swooned"]        = { "battle/defeat", 1 / 15, false },
        ["battle/succumbed"]      = { "battle/defeat", 1 / 15, false },

        ["battle/transition"]     = { "battle/intro", 1 / 15, false },
        ["battle/victory"]        = { "battle/pray", 5 / 30, true },
        ["battle/transition_out"] = { "battle/transition_out", 1 / 15, false },

        -- Battle animations (as enemy)
        ["enemy/idle"]            = { "battle_enemy/idle", 1 / 6, true },
        ["hurt"]                  = { "battle_enemy/hurt", 1, true },
        ["defeat"]                = { "battle_enemy/defeat", 1, true },
        ["enemy/transition"]      = { "battle_enemy/intro", 1 / 15, false },
        ["enemy/spell_ready"]     = { "battle_enemy/spellready", 1, true },
        ["enemy/spell"]           = { "battle_enemy/spell", 1 / 15, false, next = "enemy/idle" },
    }

    -- Table of sprite offsets (indexed by sprite name)
    self.offsets = {
        -- Movement offsets
        ["walk/left"] = { 0, 0 },
        ["walk/right"] = { 0, 0 },
        ["walk/up"] = { 0, 0 },
        ["walk/down"] = { 0, 0 },

        -- Battle offsets
        ["battle/idle"] = { -3, 2 },

        ["battle/spell"] = { -2, 2 },
        ["battle/spellend"] = { -2, 2 },
        ["battle/spellready"] = { 0, 2 },
        ["battle/defend"] = { -3, -2 },

        ["battle/defeat"] = { 0, 2 },
        ["battle/hurt"] = { -3, 2 },

        ["battle/intro"] = { -11, -3 },
        ["battle/pray"] = { -3, 2 },

        -- Battle offsets (as enemy)
        ["battle_enemy/idle"] = { 0, 2 },

        ["battle_enemy/spell"] = { -6, 2 },
        ["battle_enemy/spellready"] = { 0, 2 },

        ["battle_enemy/defeat"] = { 0, 2 },
        ["battle_enemy/hurt"] = { 0, 2 },

        ["battle_enemy/intro"] = { -1, -3 },
    }

    -- self.menu_anim = "bs_win"		-- TODO
end

function actor:onSetAnimation(sprite, anim, keep_anim)
    if anim[1] == "battle/pray" then
        local background = SnowglobeEffect(0, 0, false)
        local foreground = SnowglobeEffect(0, 0, true)
        sprite.parent:addChild(background)
        sprite.parent:addChild(foreground)
        background.layer = sprite.layer - 1
        foreground.layer = sprite.layer + 1
        background:setScale(0.5)
        foreground:setScale(0.5)
    end
end

return actor
