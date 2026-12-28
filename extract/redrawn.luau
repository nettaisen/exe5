--!strict
-- Which of the Legacy Collection's own pictures is whose (@exelib/extract/redrawn).

local redrawn = require("@exelib/extract/redrawn")

local CHIPS = redrawn.CHIPS

-- The chips whose picture is another's in other colors, but not pixel for pixel.
local LIKE = {
    black_capsule = "white_capsule",
    pink_capsule = "white_capsule",
    purple_capsule = "white_capsule",
    yellow_capsule = "white_capsule",
}

-- The chips the gallery's EXE5 has none of and its EXE6 has, with the same picture: their numbers there.
local SHARED = {
    big_hook = 302,
    cross_divide = 308,
    delta_ray_edge = 303,
    meteor_knuckle = 307,
    white_capsule = 184,
} :: { [string]: number }

local function gallery(key: string, place: number): Art?
    if SHARED[key] ~= nil then
        return art.gallery(CHIPS.exe6, SHARED[key])
    end
    return if place > 0 then art.gallery(CHIPS.exe5, place) else nil
end

-- The sets the patch cards were sold in.
local CARDS = {
    { first = 1, small = 0xF87F_4ED7, large = 0x0C0F_DCB9 },
    { first = 51, small = 0xC1F2_7212, large = 0x3582_E07C },
    { first = 101, small = 0x2983_EE85, large = 0x837D_D248 },
}

local pictures = {}

-- Give the chips their pictures redrawn.
function pictures.chips(chips: { ChipArt })
    redrawn.fill(chips, gallery, LIKE)
end

-- The collection's pictures of the rest.
function pictures.collection(): CollectionPictures
    return {
        patch_cards = redrawn.patch_cards(CARDS),
        illustrations = redrawn.ILLUSTRATIONS,
    }
end

return pictures
