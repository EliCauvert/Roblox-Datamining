-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local GuiService = game:GetService("GuiService")
local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local ReactionSizeModule = require(MomentsCommon.Enums.ReactionSize)
local ReactionTypeModule = require(MomentsCommon.Enums.ReactionType)
local Map = {
	[ReactionTypeModule.ThumbsUp] = "thumbs-up",
	[ReactionTypeModule.Heart] = "heart",
	[ReactionTypeModule.LaughJoy] = "laugh-joy",
	[ReactionTypeModule.Wow] = "wow",
	[ReactionTypeModule.Cry] = "crying",
	[ReactionTypeModule.Fire] = "fire",
	[ReactionTypeModule.Skull] = "skull"
}
local Map1 = {
	[ReactionSizeModule.XSmall] = "xsmall",
	[ReactionSizeModule.Small] = "small",
	[ReactionSizeModule.Medium] = "medium",
	[ReactionSizeModule.Large] = "large"
}
local Map2 = {
	[ReactionSizeModule.XSmall] = 20,
	[ReactionSizeModule.Small] = 24,
	[ReactionSizeModule.Medium] = 32,
	[ReactionSizeModule.Large] = 48
}
local MomentsUpdateReactionIllustrationQuality = game:DefineFastFlag("MomentsUpdateReactionIllustrationQuality", false)

local function getScaleSuffix(p1: number): string --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	return if p1 > 2.5 then "@3x" elseif p1 > 1.5 then "@2x" else ""
end

return {
	getAssetKey = function(p1)
		-- upvalues: Map (copy)
		return Map[p1]
	end,
	getAnimatedImageUri = function(p1): string
		return `rbxasset://textures/ui/Moments/Reactions/Animated/{p1}.png`
	end,
	getSizeKey = function(p1)
		-- upvalues: Map1 (copy)
		return Map1[p1]
	end,
	getSizePixels = function(p1)
		-- upvalues: Map2 (copy)
		return Map2[p1]
	end,
	getStaticImageUri = function(p1, p2, p3): string?
		-- upvalues: Map (copy), Map1 (copy), MomentsUpdateReactionIllustrationQuality (copy), GuiService (copy), getScaleSuffix (copy)
		local Entry = Map[p1]
		local Entry1 = Map1[p2]
		
		if Entry == nil or Entry1 == nil then
			return nil
		end
		local ScaleSuffix = nil
		if MomentsUpdateReactionIllustrationQuality then
			local p4 = p3 or GuiService:GetResolutionScale()
			ScaleSuffix = getScaleSuffix(p4)
		else
			ScaleSuffix = ""
		end
		return `rbxasset://textures/ui/Moments/Reactions/{Entry}-{Entry1}{ScaleSuffix}.png`
	end,
	getStickerImageUri = function(p1)
		-- upvalues: Map (copy)
		local Entry = Map[p1]
		
		return if Entry == nil then nil else `rbxasset://textures/ui/Moments/Reactions/{Entry}-large@3x.png`
	end
}