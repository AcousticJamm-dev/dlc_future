local actor, super = Class(Actor, "mooch")

function actor:init()
    super.init(self)

    self.name = "Mooch"

    self.width = 29
    self.height = 44

    self.hitbox = { 6, 34, 17, 10 }

    self.color = { 0, 1, 1 }

    self.path = "world/npcs/mooch"
    self.default = "walk"

    self.voice = "mooch"
    self.portrait_path = "face/mooch"
    self.portrait_offset = { -13, -11 }
    self.portrait_offset_top = { 0, -4 }
    self.portrait_play_speed = 1 / 6

    self.default_portrait_size = { 1, 1 }
    self.reaction_portrait_size = { 0.5, 0.5 }

    self.can_blush = false

    self.talk_sprites = {
        ["talk/down"] = 1 / 6,
        ["talk/right"] = 1 / 6,
        ["talk/left"] = 1 / 6,
        ["talk/up"] = 1 / 6
    }

    self.animations = {}

    self.offsets = {
        -- Movement offsets
        ["talk/down"] = { 0, 0 },
        ["talk/right"] = { -2, 2 },
        ["talk/left"] = { -1, 0 },
        ["talk/up"] = { 0, 1 },

        ["walk/down"] = { -1, -2 },
        ["walk/right"] = { -2, 0 },
        ["walk/left"] = { -2, 0 },
        ["walk/up"] = { -1, -1 },
    }

    self.directional_talking = true
end

function actor:onTextSound()
    Assets.stopAndPlaySound("voice/mooch")
    return true
end

return actor
