-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local ConstantsModule = require(Songbird.constants)
local CryoModule = require(Songbird.Parent.Cryo)
local ReactModule = require(Songbird.Parent.React)
local FoundationModule = require(Songbird.Parent.Foundation)
local Data = { size = ConstantsModule.ICON_SIZE }

return function(p1)
	-- upvalues: CryoModule (copy), Data (copy), ReactModule (copy), FoundationModule (copy)
	local JoinResult = CryoModule.Dictionary.join(Data, p1)
	
	return ReactModule.createElement(FoundationModule.IconButton, {
		icon = if JoinResult.isFavorited then "icons/common/ratingFilled_medium" else "icons/common/rating_medium",
		size = FoundationModule.Enums.IconSize.Medium,
		onActivated = if JoinResult.onFavorite then JoinResult.onFavorite else function() end
	})
end