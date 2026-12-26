-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("GameDetail").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Image = FoundationModule.Image
local UseExperienceBannerImageModule = require(script.Parent.Parent.useExperienceBannerImage)
local UseGameInfoModule = require(script.Parent.Parent.useGameInfo)

local function ExperienceDetailsBannerImageSkeleton()
	-- upvalues: ReactModule (copy), View (copy)
	return ReactModule.createElement(View, { tag = "size-full bg-surface-100" })
end

return {
	Skeleton = ReactModule.memo(ExperienceDetailsBannerImageSkeleton),
	Error = ReactModule.memo(function(p1)
		-- upvalues: UseGameInfoModule (copy), UseExperienceBannerImageModule (copy), ReactModule (copy), ExperienceDetailsBannerImageSkeleton (copy), Image (copy)
		local UseGameInfoModuleResult = UseGameInfoModule(p1.universeId)
		local UseExperienceBannerImageModuleResult = UseExperienceBannerImageModule(p1.universeId)
		local IsIsUnavailable: boolean = UseGameInfoModuleResult and UseGameInfoModuleResult.isUnavailable == true
		local Url = UseExperienceBannerImageModuleResult.status == "Success" and UseExperienceBannerImageModuleResult.url
		
		if IsIsUnavailable or not Url then
			return ReactModule.createElement(ExperienceDetailsBannerImageSkeleton)
		else
			return ReactModule.createElement(Image, {
				Image = UseExperienceBannerImageModuleResult.url,
				Size = UDim2.fromScale(1, 1),
				ScaleType = Enum.ScaleType.Crop
			})
		end
	end)
}