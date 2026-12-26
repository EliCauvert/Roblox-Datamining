-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local MutedErrorFunction = require(Parent.Loggers).mutedError
local FlaggedMutedErrorFunction = require(Parent.Loggers).flaggedMutedError
local _ = require(GameTile.GameTileTypes)
local TileBadgePositionCalculators = require(GameTile.GameTileConstants).TileBadgePositionCalculators

local function isValidTileBadgePosition(p1): boolean --[[ Line: 13 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: TileBadgePositionCalculators (copy), FlaggedMutedErrorFunction (copy)
	local HasTileBadgePositionCalculator = TileBadgePositionCalculators[p1] ~= nil
	
	if not HasTileBadgePositionCalculator then
		FlaggedMutedErrorFunction("GameTileOverlayBadgeInvalidPositionError", `Unsupported game tile badge position: {p1}`)
	end
	return HasTileBadgePositionCalculator
end

return function(List)
	-- upvalues: TileBadgePositionCalculators (copy), FlaggedMutedErrorFunction (copy), MutedErrorFunction (copy), isValidTileBadgePosition (copy)
	local T = {}
	
	for i, Value in List do
		if isValidTileBadgePosition(i) and #Value > 0 then
			local Entry = Value[1]
			
			if Entry.tileBadgeType and Entry.analyticsId then
				T[i] = { Value[1] }
			else
				MutedErrorFunction("Invalid tile badge metadata.")
			end
		end
	end
	return T
end