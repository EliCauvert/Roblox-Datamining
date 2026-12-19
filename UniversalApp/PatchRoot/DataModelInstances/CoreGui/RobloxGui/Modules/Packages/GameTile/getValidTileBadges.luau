local GameTile = script:FindFirstAncestor("GameTile")
local GameTileErrorsModule = require(GameTile.Generated.GameTileErrors)
local GameTileTypesModule = require(GameTile.GameTileTypes)
local Tbl = {}

for _, tILEBADGEPOSITION in GameTileTypesModule.TILE_BADGE_POSITIONS do
	Tbl[tILEBADGEPOSITION] = true
end
table.freeze(Tbl)

local function _(p1): boolean
	-- upvalues: Tbl (copy), GameTileErrorsModule (copy)
	local HasEntry = Tbl[p1] ~= nil
	
	if not HasEntry then
		GameTileErrorsModule.report("tileBadge", `Unsupported game tile badge position: {p1}`, {
			source = "GameTileOverlayBadgeInvalidPositionError",
			muted = true
		})
	end
	return HasEntry
end

return function(List)
	-- upvalues: Tbl (copy), GameTileErrorsModule (copy)
	local t = {}
	
	for i, value in List do
		local HasEntry = Tbl[i] ~= nil
		
		if not HasEntry then
			GameTileErrorsModule.report("tileBadge", `Unsupported game tile badge position: {i}`, {
				source = "GameTileOverlayBadgeInvalidPositionError",
				muted = true
			})
		end
		if HasEntry and #value > 0 then
			local Entry = value[1]
			
			if Entry.tileBadgeType and Entry.analyticsId then
				t[i] = { value[1] }
			else
				GameTileErrorsModule.report("tileBadge", "Invalid tile badge metadata.", { muted = true })
			end
		end
	end
	return t
end