-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local ReactModule = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local _ = require(UserList.Common.Types)
local _ = require(UserList.Common.Enums)
local BaseRowModule = require(script.Parent.BaseRow)
local UseContactsDataModule = require(UserList.Hooks.useContactsData)
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagProfilePlatformSeededPymk = require(Parent.SharedFlags).FFlagProfilePlatformSeededPymk

return ReactModule.memo(function(p1)
	-- upvalues: UseContactsDataModule (copy), ReactModule (copy), BaseRowModule (copy), FFlagUserRowCtaAnalytics (copy), FFlagUserListSurfaceExtensions (copy), FFlagProfilePlatformSeededPymk (copy)
	local UseContactsDataModuleResult = UseContactsDataModule(p1.entityId)
	
	if UseContactsDataModuleResult == nil then
		return nil
	else
		return ReactModule.createElement(BaseRowModule, {
			avatarThumbnailUrl = UseContactsDataModuleResult.avatarThumbnailUrl,
			analytics = if FFlagUserRowCtaAnalytics then p1.analytics else nil,
			analyticsIndex = if FFlagUserRowCtaAnalytics then p1.analyticsIndex else nil,
			analyticsTargetId = if FFlagUserRowCtaAnalytics then p1.entityId else nil,
			isSelfProfileCta = if FFlagUserRowCtaAnalytics then p1.isSelfProfileCta else nil,
			onCtaActivated = if FFlagUserRowCtaAnalytics then p1.onCtaActivated else nil,
			title = UseContactsDataModuleResult.name,
			layoutMode = p1.layoutMode,
			onActivated = p1.onActivated,
			isTitleLoading = if p1.loadingState and p1.loadingState.title ~= nil then p1.loadingState.title else UseContactsDataModuleResult.isLoading,
			isContextualInfoLoading = p1.loadingState and p1.loadingState.contextualInfo,
			contextualInfo = p1.contextualInfo,
			primaryCta = p1.primaryCta,
			secondaryCta = p1.secondaryCta,
			trailingContent = p1.trailingContent,
			layoutOrder = p1.layoutOrder,
			disableRowActivation = if FFlagUserListSurfaceExtensions and p1.configs then p1.configs.disableRowActivation else nil,
			textTruncation = if FFlagProfilePlatformSeededPymk and p1.configs then p1.configs.textTruncation else nil
		})
	end
end)