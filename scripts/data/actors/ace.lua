local actor, super = Class(Actor, "ace")

function actor:init()
    super.init(self)

    self.name = "Ace"

    self.width = 25
    self.height = 47

    self.hitbox = { 5, 37, 15, 10 }

    self.color = { 0, 1, 1 }

    self.path = "world/npcs/ace"
    self.default = "walk"

    self.voice = "ace"
    self.portrait_path = "face/ace"
    self.portrait_offset = { -11, -11 }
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
        ["talk/right"] = { 3, 0 },
        ["talk/left"] = { 3, 0 },
        ["talk/up"] = { 0, 0 },

        ["walk/down"] = { 1, -1 },
        ["walk/right"] = { 3, 0 },
        ["walk/left"] = { 3, 0 },
        ["walk/up"] = { 1, -1 },
    }

    self.directional_talking = true
end

function actor:onTextSound()
    Assets.stopAndPlaySound("voice/ace")
    return true
end

return actor
