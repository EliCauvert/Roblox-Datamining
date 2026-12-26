-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseSocialTabsContextModule = require(SocialTabsPage.Contexts.useSocialTabsContext)
local FFlagSocialTabsPageSplitPaneLayout = require(Parent.SharedFlags).FFlagSocialTabsPageSplitPaneLayout
local View = FoundationModule.View
local Text = FoundationModule.Text
local IconButton = FoundationModule.IconButton
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local ButtonVariant = FoundationModule.Enums.ButtonVariant

return function(p1)
	-- upvalues: UseSocialTabsContextModule (copy), UseNavigationFunction (copy), ReactModule (copy), View (copy), FFlagSocialTabsPageSplitPaneLayout (copy), IconButton (copy), IconName (copy), IconSize (copy), ButtonVariant (copy), Text (copy)
	local UseSocialTabsContextModuleResult = UseSocialTabsContextModule()
	local UseNavigationResult = UseNavigationFunction()
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseNavigationResult (copy)
		UseNavigationResult.goBack()
	end, { UseNavigationResult })
	
	return ReactModule.createElement(View, {
		tag = "row align-y-center gap-small size-full-0 auto-y padding-x-xlarge bg-surface-0",
		LayoutOrder = p1.layoutOrder
	}, {
		BackButton = if FFlagSocialTabsPageSplitPaneLayout and p1.hideBackButton then ReactModule.createElement(View, { LayoutOrder = 1, Size = UDim2.fromOffset(36, 36) }) else ReactModule.createElement(IconButton, {
			LayoutOrder = 1,
			icon = IconName.ChevronLargeLeft,
			size = IconSize.Medium,
			variant = ButtonVariant.Utility,
			onActivated = UseResult
		}),
		Title = ReactModule.createElement(Text, {
			tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
			LayoutOrder = 2,
			Text = UseSocialTabsContextModuleResult.title or ""
		})
	})
end