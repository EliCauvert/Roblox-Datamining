-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseRevealProgressModule = require(ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.useRevealProgress)
local Chip = FoundationModule.Chip
local View = FoundationModule.View
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local ChipSize = FoundationModule.Enums.ChipSize
local ChipVariant = FoundationModule.Enums.ChipVariant
local IconName = FoundationModule.Enums.IconName
local Ids = { "ShopChip" }

return function(p1)
	-- upvalues: UseLocalizationFunction (copy), ReactModule (copy), Chip (copy), IconName (copy), ChipSize (copy), ChipVariant (copy), UsePreferencesFunction (copy), UseRevealProgressModule (copy), Ids (copy), View (copy)
	local Element = ReactModule.createElement(Chip, {
		testId = "InspectAvatarShopChip",
		text = UseLocalizationFunction({ label = "Feature.Profile.Header.InspectAndBuy.Tooltip" }).label,
		leading = IconName.ShoppingCart,
		size = ChipSize.Small,
		variant = ChipVariant.Utility,
		onActivated = p1.onActivated
	})
	local Progress = UseRevealProgressModule({
		ids = Ids,
		isShown = p1.isReady,
		isInstant = UsePreferencesFunction().reducedMotion == true
	}).progress
	local Fade = p1.fade
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Progress (copy), Fade (copy), ReactModule (upval)
		local MapResult = Progress:map(function(p2): number
			return 1 - (p2.ShopChip or 0)
		end)
		
		return if Fade then ReactModule.joinBindings({ hidden = MapResult, fade = Fade }):map(function(p2): number
			return (math.max(p2.hidden, p2.fade))
		end) else MapResult
	end, { Progress, Fade })
	
	return ReactModule.createElement(View, {
		tag = "anchor-bottom-right auto-xy radius-circle bg-over-media-100",
		ZIndex = 5,
		Position = UDim2.new(1, -12, 1, -(12 + (p1.bottomInset or 0))),
		GroupTransparency = UseMemoResult,
		Visible = ReactModule.useMemo(function()
			-- upvalues: UseMemoResult (copy)
			return UseMemoResult:map(function(A: number): boolean
				return A < 0.99
			end)
		end, { UseMemoResult })
	}, { Chip = Element })
end