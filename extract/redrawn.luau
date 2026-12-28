--!strict
-- Which picture of the Legacy Collection's chip gallery is each chip's (@exelib/extract/redrawn).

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

return function(chips: { ChipArt })
    redrawn.fill(chips, gallery, LIKE)
end
