-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UIBloxModule = require(Parent.UIBlox)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local SocialLinksCarouselModule = require(ProfilePlatform.Components.SocialLinks.SocialLinksCarousel)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local TextKeysModule = require(ProfilePlatform.Common.TextKeys)
local SocialMediaTypes = EnumsModule.SocialMediaTypes
local Images = UIBloxModule.App.ImageSet.Images
local Map = {
	[SocialMediaTypes.Twitter] = Images["icons/brands/x"],
	[SocialMediaTypes.Facebook] = Images["icons/brands/facebook"],
	[SocialMediaTypes.Discord] = Images["icons/brands/discord"],
	[SocialMediaTypes.YouTube] = Images["icons/brands/youtube"],
	[SocialMediaTypes.Twitch] = Images["icons/brands/twitch"],
	[SocialMediaTypes.Guilded] = Images["icons/brands/guilded"],
	[SocialMediaTypes.X] = Images["icons/brands/x"]
}

return function(p1)
	-- upvalues: UseProfileJsonComponentModule (copy), EnumsModule (copy), UseLocalizationFunction (copy), TextKeysModule (copy), Map (copy), ReactModule (copy), SocialLinksCarouselModule (copy)
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.SocialLinks)
	local UseLocalizationResult = UseLocalizationFunction({
		facebook = TextKeysModule.Facebook,
		twitter = TextKeysModule.X,
		youtube = TextKeysModule.YouTube,
		twitch = TextKeysModule.Twitch,
		guilded = TextKeysModule.Guilded,
		discord = TextKeysModule.Discord,
		x = TextKeysModule.X
	})
	
	local function v13(List)
		-- upvalues: UseLocalizationResult (copy), Map (upval)
		local List1 = {}
		
		for Key, Value in pairs(List) do
			local UseLocalizationResultEntry = UseLocalizationResult[Key]
			local Entry = Map[Key]
			
			if Value and Entry then
				table.insert(List1, {
					key = Key,
					logo = Map[Key],
					url = Value.url,
					name = UseLocalizationResultEntry
				})
			end
		end
		return List1
	end
	
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: v13 (copy), UseProfileJsonComponentModuleResult (copy)
		return (v13(UseProfileJsonComponentModuleResult))
	end, {
		UseProfileJsonComponentModuleResult,
		UseLocalizationResult
	})
	
	if #UseMemoResult > 0 then
		return ReactModule.createElement(SocialLinksCarouselModule, {
			layoutOrder = p1.layoutOrder,
			items = UseMemoResult,
			title = p1.title
		})
	else
		return ReactModule.None
	end
end