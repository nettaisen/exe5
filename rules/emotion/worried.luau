--!strict
-- Whether the side's emotion is what EXE5 calls worried (emotion 1, 0x08012740: a mood under 65): worried, or MegaMan's
-- critical, EXE5 DS's face for a worried navi a shout would help (../status).
return function(side: number): boolean
    local emotion = battle.emotion(side)
    return emotion == Emotion.worried
        or (emotion == Emotion.critical and battle.navi(side).navi.forms ~= nil)
end
