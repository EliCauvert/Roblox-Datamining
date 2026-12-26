-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AppTopBanner = script:FindFirstAncestor("AppTopBanner")
local Parent = AppTopBanner.Parent
local CryoModule = require(Parent.Cryo)
local RoduxModule = require(Parent.Rodux)
local AppTopBannerTypeModule = require(AppTopBanner.Enums.AppTopBannerType)
local ConstantsModule = require(AppTopBanner.Constants)
local SetAppTopBannerModule = require(AppTopBanner.Actions.SetAppTopBanner)
local DisableAppTopBannerModule = require(AppTopBanner.Actions.DisableAppTopBanner)
local Data = {
	isDisabled = true,
	expanded = false,
	appTopBannerContentProps = nil,
	appTopBannerContentHeight = 0,
	appTopBannerType = AppTopBannerTypeModule.None,
	onAppTopBannerClick = function() end
}

return RoduxModule.createReducer(Data, {
	[SetAppTopBannerModule.name] = function(JoinResult, p1)
		-- upvalues: CryoModule (copy), ConstantsModule (copy), Data (copy)
		local IsDisabled = JoinResult.isDisabled
		
		if p1.expanded then
			JoinResult = CryoModule.Dictionary.join(JoinResult, {
				expanded = p1.expanded,
				appTopBannerType = p1.appTopBannerType,
				appTopBannerContentProps = p1.appTopBannerContentProps,
				onAppTopBannerClick = p1.onAppTopBannerClick,
				appTopBannerContentHeight = p1.appTopBannerContentHeight or ConstantsModule.CONTENT_HEIGHT,
				isDisabled = IsDisabled
			})
			
			return JoinResult
		end
		if JoinResult.expanded ~= p1.expanded then
			JoinResult = CryoModule.Dictionary.join(Data, { isDisabled = IsDisabled })
		end
		return JoinResult
	end,
	[DisableAppTopBannerModule.name] = function(p1, p2)
		-- upvalues: CryoModule (copy)
		return if p1.isDisabled == p2.isDisabled then p1 else CryoModule.Dictionary.join(p1, { isDisabled = not p1.isDisabled })
	end
})