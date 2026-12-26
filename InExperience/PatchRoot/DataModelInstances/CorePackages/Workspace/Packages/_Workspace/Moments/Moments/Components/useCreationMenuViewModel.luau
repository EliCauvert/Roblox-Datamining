-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("Moments").Parent
local BuilderIconsModule = require(Parent.BuilderIcons)
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local _ = require(Parent.Foundation)
local InputHandlersModule = require(Parent.InputHandlers)
local LocalizationModule = require(Parent.Localization)
local MomentsCommonModule = require(Parent.MomentsCommon)
local ReactModule = require(Parent.React)
local ReactFocusNavigationModule = require(Parent.ReactFocusNavigation)
local Image = BuilderIconsModule.Icon.Image
local FrameVideoCamera = BuilderIconsModule.Icon.FrameVideoCamera
local UseLocalizationFunction = LocalizationModule.Hooks.useLocalization
local UseToggleStateFunction = MomentsCommonModule.Hooks.useToggleState
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtilsModule.FocusNavigationEventNameEnum
local UseFocusOnMountFunction = FocusNavigationUtilsModule.useFocusOnMount
local UseFocusRootFunction = FocusNavigationUtilsModule.useFocusRoot
local Map = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}
local Config = {
	gallery = "Feature.Captures.Title.Gallery",
	myAvatars = "Feature.Avatar.Label.Title.MyAvatars"
}

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), Config (copy), UseToggleStateFunction (copy), ReactModule (copy), FocusNavigationEventNameEnum (copy), InputHandlersModule (copy), UseFocusRootFunction (copy), FocusNavigableSurfaceIdentifierEnum (copy), Map (copy), ReactFocusNavigationModule (copy), UseFocusOnMountFunction (copy), Image (copy), FrameVideoCamera (copy)
	local UseLocalizationResult = UseLocalizationFunction(Config)
	local UseToggleStateResult = UseToggleStateFunction()
	local DisableFunction = UseToggleStateResult.disable
	local UseFocusRootResult = UseFocusRootFunction({
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isFocusable = UseToggleStateResult.enabled,
		eventMap = Map,
		eventHandlers = ReactModule.useMemo(function()
			-- upvalues: FocusNavigationEventNameEnum (upval), InputHandlersModule (upval), DisableFunction (copy)
			return {
				[FocusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlersModule.onRelease(function(p2)
						-- upvalues: DisableFunction (upval)
						DisableFunction()
						p2:cancel()
					end)
				}
			}
		end, { DisableFunction })
	})
	local UseDefaultFocusBehaviorResult, UseDefaultFocusBehaviorResult2 = ReactFocusNavigationModule.useDefaultFocusBehavior(UseFocusRootResult)
	local UseFocusOnMountResult = UseFocusOnMountFunction(UseDefaultFocusBehaviorResult)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: p1 (copy), UseToggleStateResult (copy)
		if p1.onTriggerActivated ~= nil then
			p1.onTriggerActivated()
		end
		if UseToggleStateResult.enabled then
			UseToggleStateResult.disable()
		else
			UseToggleStateResult.enable()
		end
	end, {
		p1.onTriggerActivated,
		UseToggleStateResult.enabled,
		UseToggleStateResult.enable,
		UseToggleStateResult.disable
	})
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy), p1 (copy)
		UseToggleStateResult.disable()
		p1.onCreateFromCaptures()
	end, { UseToggleStateResult.disable, p1.onCreateFromCaptures })
	local UseResult2 = ReactModule.useCallback(function()
		-- upvalues: UseToggleStateResult (copy), p1 (copy)
		UseToggleStateResult.disable()
		p1.onCreateFromAvatar()
	end, { UseToggleStateResult.disable, p1.onCreateFromAvatar })
	
	return {
		isOpen = UseToggleStateResult.enabled,
		items = ReactModule.useMemo(function()
			-- upvalues: Image (upval), UseFocusOnMountResult (copy), UseLocalizationResult (copy), UseResult1 (copy), FrameVideoCamera (upval), UseResult2 (copy)
			return {
				{
					id = "gallery",
					icon = Image,
					ref = UseFocusOnMountResult,
					text = UseLocalizationResult.gallery,
					onActivated = UseResult1
				},
				{
					id = "myAvatars",
					icon = FrameVideoCamera,
					text = UseLocalizationResult.myAvatars,
					onActivated = UseResult2
				}
			}
		end, {
			UseLocalizationResult,
			UseResult1,
			UseResult2,
			UseFocusOnMountResult
		}),
		menuRef = UseDefaultFocusBehaviorResult2,
		onToggle = UseResult,
		onPressedOutside = DisableFunction
	}
end