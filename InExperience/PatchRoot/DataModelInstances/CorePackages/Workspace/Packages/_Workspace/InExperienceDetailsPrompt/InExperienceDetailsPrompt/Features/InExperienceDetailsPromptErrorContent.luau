-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("InExperienceDetailsPrompt").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local View = FoundationModule.View
local Icon = FoundationModule.Icon
local Enums = FoundationModule.Enums
local Text = FoundationModule.Text
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local EnumGameDetailErrorTypes = require(Parent.DiscoveryTypes).EnumGameDetailErrorTypes

local function getErrorDisplayMessage(ErrorType, p1) --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EnumGameDetailErrorTypes (copy)
	return if ErrorType == EnumGameDetailErrorTypes.ExperienceUnavailable then p1.experienceUnavailable else p1.noInternet
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), UseLocalizationFunction (copy), EnumGameDetailErrorTypes (copy), ReactModule (copy), View (copy), Icon (copy), Enums (copy), Text (copy), getErrorDisplayMessage (copy)
	local UseTokensResult = UseTokensFunction()
	local UseLocalizationResult = UseLocalizationFunction({
		experienceUnavailable = "Feature.GamePage.QuickLaunch.LaunchError.TemporarilyUnavailable",
		noInternet = "Feature.EmptyStatePage.Message.NoInternet"
	})
	
	return ReactModule.createElement(View, {
		tag = "col size-full-0 auto-y items-center gap-medium padding-bottom-large padding-top-large"
	}, {
		Icon = ReactModule.createElement(Icon, {
			layoutOrder = 1,
			name = Enums.IconName.TriangleExclamation,
			size = UseTokensResult.Size.Size_1700
		}),
		Message = ReactModule.createElement(Text, {
			tag = "text-body-large size-full-0 auto-y text-center text-wrap",
			layoutOrder = 2,
			Text = getErrorDisplayMessage(p1.errorType, UseLocalizationResult)
		})
	})
end