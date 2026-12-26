-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local ReactModule = require(Parent.React)
local Badge = require(Parent.Foundation).Badge
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local UseRemainingTimeModule = require(AvatarExperienceUIKit.Utils.useRemainingTime)

local function getTimerText(p1, p2) --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
	local Unit = p1.unit
	local IsNotValueMatch = p1.value ~= 1
	
	return if Unit == "days" then if IsNotValueMatch then p2.dayPlural else p2.daySingular elseif Unit == "hours" then if IsNotValueMatch then p2.hourPlural else p2.hourSingular elseif Unit == "minutes" then if IsNotValueMatch then p2.minutePlural else p2.minuteSingular elseif IsNotValueMatch then p2.secondPlural else p2.secondSingular
end

return function(Frame)
	-- upvalues: UseRemainingTimeModule (copy), UseLocalizationFunction (copy), ReactModule (copy), Badge (copy), getTimerText (copy)
	local UseRemainingTimeModuleResult = UseRemainingTimeModule(Frame.endTime)
	local Value = if UseRemainingTimeModuleResult then UseRemainingTimeModuleResult.value else 0
	local UseLocalizationResult = UseLocalizationFunction({
		daySingular = "Feature.Catalog.Label.Timer.Day.Singular",
		hourSingular = "Feature.Catalog.Label.Timer.Hour.Singular",
		minuteSingular = "Feature.Catalog.Label.Timer.Minute.Singular",
		secondSingular = "Feature.Catalog.Label.Timer.Second.Singular",
		dayPlural = { "Feature.Catalog.Label.Timer.Day.Plural", number = Value },
		hourPlural = {
			"Feature.Catalog.Label.Timer.Hour.Plural",
			number = Value
		},
		minutePlural = {
			"Feature.Catalog.Label.Timer.Minute.Plural",
			number = Value
		},
		secondPlural = {
			"Feature.Catalog.Label.Timer.Second.Plural",
			number = Value
		}
	})
	
	if not UseRemainingTimeModuleResult or UseRemainingTimeModuleResult.value < 0 then
		return nil
	else
		return ReactModule.createElement(Badge, {
			LayoutOrder = Frame.LayoutOrder,
			text = getTimerText(UseRemainingTimeModuleResult, UseLocalizationResult),
			variant = Frame.badgeVariant
		})
	end
end