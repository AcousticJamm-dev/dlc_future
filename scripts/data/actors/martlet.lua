local actor, super = Class(Actor, "martlet")

function actor:init()
    super.init(self)

    self.name = "Martlet"

    self.width = 31
    self.height = 49

    self.hitbox = { 5, 39, 17, 10 }

    self.color = { 0, 1, 1 }

    self.path = "world/npcs/martlet"
    self.default = "walk"

    self.voice = "martlet"
    self.portrait_path = "face/martlet"
    self.portrait_offset = { -17, -17 }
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

    self.animations = {
        -- Cutscene animations
        -- 1 / 15, 1 / 12, or 1 / 9???? All are used at various points in UTY UGGHHH where's the damn consistency
        ["fly_away"] = { "fly_away", 1 / 12, false },
    }

    self.offsets = {
        -- Movement offsets
        ["talk/down"] = { 0, 0 },
        ["talk/right"] = { 1, -5 },
        ["talk/left"] = { 3, -5 },
        ["talk/up"] = { -4, -5 },

        ["walk/down"] = { -7, -7 },
        ["walk/right"] = { -13, -1 },
        ["walk/left"] = { -11, -1 },
        ["walk/up"] = { -4, -5 },

        ["run/down"] = { 1, 2 },
        ["run/right"] = { -3, 8 },
        ["run/left"] = { -3, 8 },
        ["run/up"] = { 2, 1 },

        -- Cutscene offsets
        ["fly_away"] = { -16, -151 },
    }

    self.running_sprites = true
    self.directional_talking = true
end

function actor:onTextSound()
    Assets.stopAndPlaySound("voice/martlet")
    return true
end

return actor
