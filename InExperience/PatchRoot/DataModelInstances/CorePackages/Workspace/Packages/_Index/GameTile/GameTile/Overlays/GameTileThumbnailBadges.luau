-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local FlaggedMutedErrorFunction = require(Parent.Loggers).flaggedMutedError
local UseTokensFunction = require(Parent.Foundation).Hooks.useTokens
local ReactModule = require(Parent.React)
local GameTileConstantsModule = require(GameTile.GameTileConstants)
local GameTileOverlayBadgeModule = require(GameTile.Overlays.GameTileOverlayBadge)
local _ = require(GameTile.GameTileTypes)
local TileBadgeIconNamesByType = GameTileConstantsModule.TileBadgeIconNamesByType
local TileBadgeComponentTypeValues = GameTileConstantsModule.TileBadgeComponentTypeValues

local function getBadgeStyleOptions(p1, TileBadgeComponentType)
	-- upvalues: TileBadgeComponentTypeValues (copy), FlaggedMutedErrorFunction (copy)
	local Map = {
		[TileBadgeComponentTypeValues.Pill] = {
			backgroundColorStyle = p1.Color.Extended.White.White_90,
			contentColorStyle = p1.LightMode.Content.Emphasis,
			cornerRadius = UDim.new(1, 0),
			verticalPadding = p1.Size.Size_150
		},
		[TileBadgeComponentTypeValues.RoundedRectangle] = {
			backgroundColorStyle = p1.Color.Extended.Black.Black_90,
			contentColorStyle = p1.DarkMode.Content.Emphasis,
			cornerRadius = UDim.new(0.2, 0),
			verticalPadding = p1.Size.Size_100
		}
	}
	local Entry = TileBadgeComponentType and Map[TileBadgeComponentType]
	
	if TileBadgeComponentType ~= nil and not Entry then
		FlaggedMutedErrorFunction("GameTileOverlayBadgeInvalidComponentTypeError", `Unsupported game tile badge component type: {TileBadgeComponentType}`)
	end
	return Entry or Map[TileBadgeComponentTypeValues.Pill]
end

return ReactModule.memo(function(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), GameTileConstantsModule (copy), FlaggedMutedErrorFunction (copy), TileBadgeIconNamesByType (copy), GameTileOverlayBadgeModule (copy), getBadgeStyleOptions (copy)
	local Padding = nil
	local UseTokensResult = UseTokensFunction()
	Padding = p1.padding or UseTokensResult.Padding.Medium
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseResult = ReactModule.useCallback(function(Frame)
		-- upvalues: UseBindingResult2 (copy), Padding (ref)
		UseBindingResult2(Frame.AbsoluteSize.X - Padding * 2)
	end, { Padding })
	local Elements = {}
	
	for i, Value in p1.tileBadgesByPosition do
		local Position = nil
		local AnchorPoint = nil
		local TileBadgePositionCalculator = GameTileConstantsModule.TileBadgePositionCalculators[i]
		
		if TileBadgePositionCalculator then
			Position, AnchorPoint = TileBadgePositionCalculator(Padding)
		else
			FlaggedMutedErrorFunction("GameTileOverlayBadgeInvalidPositionError", `Unsupported game tile badge position: {i}`)
		end
		if #Value > 0 then
			local Entry = Value[1]
			local List = nil
			
			if Entry.icons and #Entry.icons > 0 then
				List = {}
				
				for _, Icon in Entry.icons do
					local TileBadgeIconNamesByTypeEntry = TileBadgeIconNamesByType[Icon]
					
					if TileBadgeIconNamesByTypeEntry then
						table.insert(List, TileBadgeIconNamesByTypeEntry)
					else
						warn(`Unsupported game tile badge icon type: {Icon}`)
					end
				end
			end
			Elements[i .. "TileBadge"] = ReactModule.createElement(GameTileOverlayBadgeModule, {
				Position = Position,
				AnchorPoint = AnchorPoint,
				maxWidthBinding = UseBindingResult,
				icons = List,
				text = Entry.text,
				styleOptions = getBadgeStyleOptions(UseTokensResult, Entry.tileBadgeComponentType)
			})
		end
	end
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0),
		[ReactModule.Change.AbsoluteSize] = UseResult
	}, Elements)
end)