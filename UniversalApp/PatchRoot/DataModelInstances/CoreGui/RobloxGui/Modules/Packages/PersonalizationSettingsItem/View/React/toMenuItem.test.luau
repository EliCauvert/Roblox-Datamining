local Parent = script:FindFirstAncestor("PersonalizationSettingsItem").Parent
local FoundationModule = require(Parent.Foundation)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ToMenuItemModule = require(script.Parent.toMenuItem)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
JestGlobalsModule.describe("toMenuItem", function()
	-- upvalues: ItFunction (copy), Jest (copy), ToMenuItemModule (copy), ExpectFunction (copy), FoundationModule (copy)
	ItFunction("SHOULD add the Gear icon and keep the id, text and activation", function()
		-- upvalues: Jest (upval), ToMenuItemModule (upval), ExpectFunction (upval), FoundationModule (upval)
		local FnResult = Jest.fn()
		local PersonalizedRecommendations = ToMenuItemModule({
			id = "personalizationSettings",
			text = "Personalized recommendations",
			onActivated = FnResult
		})
		ExpectFunction(PersonalizedRecommendations.id).toBe("personalizationSettings")
		ExpectFunction(PersonalizedRecommendations.text).toBe("Personalized recommendations")
		ExpectFunction(PersonalizedRecommendations.icon).toBe(FoundationModule.Enums.IconName.Gear)
		PersonalizedRecommendations.onActivated()
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
end)