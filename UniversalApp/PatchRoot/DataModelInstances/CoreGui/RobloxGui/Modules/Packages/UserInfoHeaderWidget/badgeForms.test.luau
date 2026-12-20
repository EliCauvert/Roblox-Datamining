local Parent = script:FindFirstAncestor("UserInfoHeaderWidget").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BadgeCapModule = require(script.Parent.badgeCap)
local BadgeFormsModule = require(script.Parent.badgeForms)
local BadgeMinWidthModule = require(script.Parent.badgeMinWidth)
local BadgeWidthModule = require(script.Parent.badgeWidth)
local TextWidthModule = require(Parent.LayoutCore.textWidth)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)(JestGlobalsModule.afterEach)

local function _(DisplayName, IsVerified, HasRobloxSubscription)
	return {
		username = "user",
		displayName = DisplayName,
		isVerified = IsVerified,
		hasRobloxSubscription = HasRobloxSubscription
	}
end

local _ = function(List, Name)
	for _, value in List do
		if value.name == Name then
			return value
		end
	end
	return nil
end

DescribeFunction("badgeForms", function()
	-- upvalues: ItFunction (copy), Callback (copy), GetStoreModule (copy), BadgeFormsModule (copy), ExpectFunction (copy), BadgeWidthModule (copy), TextWidthModule (copy), BadgeCapModule (copy), BadgeMinWidthModule (copy)
	ItFunction("is one hidden form with no user and with no name", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeFormsModule (upval), ExpectFunction (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeFormsModuleResult = BadgeFormsModule(nil, Tokens)
		ExpectFunction(#BadgeFormsModuleResult).toBe(1)
		ExpectFunction(BadgeFormsModuleResult[1].name).toBe("hidden")
		ExpectFunction(BadgeFormsModuleResult[1].isHidden).toBe(true)
		ExpectFunction(BadgeFormsModuleResult[1].min).toBe(0)
		ExpectFunction(#BadgeFormsModule({
			displayName = "",
			username = "",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)).toBe(1)
	end)
	ItFunction("steps full, ellipsized, avatar, hidden for a name that fits, each later form ranked in that order", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeFormsModule (upval), ExpectFunction (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeFormsModuleResult = BadgeFormsModule({
			displayName = "Builderman",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true
		}, Tokens)
		ExpectFunction(#BadgeFormsModuleResult).toBe(4)
		ExpectFunction(BadgeFormsModuleResult[1].name).toBe("full")
		ExpectFunction(BadgeFormsModuleResult[2].name).toBe("ellipsized")
		ExpectFunction(BadgeFormsModuleResult[3].name).toBe("avatar")
		ExpectFunction(BadgeFormsModuleResult[4].name).toBe("hidden")
		ExpectFunction(BadgeFormsModuleResult[1].rank).toBeNil()
		ExpectFunction(BadgeFormsModuleResult[3].min).toBe(Tokens.Size.Size_900)
		ExpectFunction(BadgeFormsModuleResult[3].max).toBeNil()
		ExpectFunction(BadgeFormsModuleResult[4].isHidden).toBe(true)
		local v1 = 0
		
		for i = 2, #BadgeFormsModuleResult do
			local Rank = BadgeFormsModuleResult[i].rank
			ExpectFunction(v1 < Rank).toBe(true)
			v1 = Rank
			ExpectFunction(BadgeFormsModuleResult[i].slot).toBe("trailing")
			ExpectFunction(BadgeFormsModuleResult[i].min <= BadgeFormsModuleResult[i - 1].min).toBe(true)
		end
	end)
	ItFunction("draws full at exactly its natural width, never shrunk: min = max = badgeWidth", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeFormsModule (upval), ExpectFunction (upval), BadgeWidthModule (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local config = {
			displayName = "Builderman",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true
		}
		local BadgeFormsModuleResultEntry = BadgeFormsModule(config, Tokens)[1]
		ExpectFunction(BadgeFormsModuleResultEntry.min).toBe(BadgeFormsModuleResultEntry.max)
		ExpectFunction(BadgeFormsModuleResultEntry.max).toBe(BadgeWidthModule(config, Tokens))
	end)
	ItFunction("cuts the name below its natural width in ellipsized, with no marks", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeFormsModule (upval), TextWidthModule (upval), ExpectFunction (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeFormsModuleResult = BadgeFormsModule({
			displayName = "Builderman",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true
		}, Tokens)
		local v2 = nil
		
		for _, value in BadgeFormsModuleResult do
			if value.name == "ellipsized" then
				v2 = value
				break
			end
		end
		local NewSize = Tokens.Size.Size_900 + Tokens.Gap.Small
		ExpectFunction(v2.max).toBe(NewSize + math.ceil((TextWidthModule("Builderman", Tokens.Typography.HeadingSmall, 1e999))))
		local Max = v2.max
		local v3 = nil
		
		for _, value1 in BadgeFormsModuleResult do
			if value1.name == "full" then
				v3 = value1
				break
			end
		end
		ExpectFunction(Max < v3.max).toBe(true)
		ExpectFunction(v2.min).toBe(NewSize + math.ceil((TextWidthModule("B" .. utf8.char(8230), Tokens.Typography.HeadingSmall, 1e999))))
		ExpectFunction(NewSize < v2.min).toBe(true)
		ExpectFunction(v2.min < v2.max).toBe(true)
	end)
	ItFunction("has no full form for a name past the cap, and ellipsized counts the width the badge draws", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeFormsModule (upval), ExpectFunction (upval), BadgeWidthModule (upval), BadgeCapModule (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeFormsModuleResult = BadgeFormsModule({
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true,
			displayName = string.rep("W", 80)
		}, Tokens)
		local v4 = nil
		
		for _, value in BadgeFormsModuleResult do
			if value.name == "full" then
				v4 = value
				break
			end
		end
		ExpectFunction(v4).toBeNil()
		ExpectFunction(BadgeFormsModuleResult[1].name).toBe("ellipsized")
		ExpectFunction(BadgeFormsModuleResult[1].max).toBe(BadgeWidthModule({
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false,
			displayName = string.rep("W", 80)
		}, Tokens))
		ExpectFunction(BadgeFormsModuleResult[1].max <= BadgeCapModule(Tokens)).toBe(true)
	end)
	ItFunction("has no full form when the name fits but its marks push it past the cap", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeCapModule (upval), BadgeMinWidthModule (upval), TextWidthModule (upval), BadgeFormsModule (upval), ExpectFunction (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeCapModuleResult = BadgeCapModule(Tokens)
		local BadgeMinWidthModuleResult = BadgeMinWidthModule({
			displayName = "x",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)
		local DisplayName = "W"
		while BadgeMinWidthModuleResult + math.ceil((TextWidthModule(DisplayName .. "W", Tokens.Typography.HeadingSmall, 1e999))) <= BadgeCapModuleResult do
			DisplayName ..= "W"
		end
		local BadgeFormsModuleResult = BadgeFormsModule({
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false,
			displayName = DisplayName
		}, Tokens)
		local BadgeFormsModuleResult1 = BadgeFormsModule({
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true,
			displayName = DisplayName
		}, Tokens)
		local v5 = nil
		
		for _, value in BadgeFormsModuleResult do
			if value.name == "full" then
				v5 = value
				break
			end
		end
		ExpectFunction(v5).never.toBeNil()
		local v6 = nil
		
		for _, value1 in BadgeFormsModuleResult1 do
			if value1.name == "full" then
				v6 = value1
				break
			end
		end
		ExpectFunction(v6).toBeNil()
	end)
	ItFunction("keeps its form when marks arrive for the same name (the forms come from one record)", function()
		-- upvalues: Callback (upval), GetStoreModule (upval), BadgeFormsModule (upval), ExpectFunction (upval), BadgeMinWidthModule (upval)
		Callback()
		local Tokens = GetStoreModule().getTokens(false)
		local BadgeFormsModuleResult = BadgeFormsModule({
			displayName = "Ann",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens)
		local BadgeFormsModuleResult1 = BadgeFormsModule({
			displayName = "Ann",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true
		}, Tokens)
		ExpectFunction(BadgeFormsModuleResult[1].name).toBe("full")
		ExpectFunction(BadgeFormsModuleResult1[1].name).toBe("full")
		ExpectFunction(BadgeFormsModuleResult1[1].min).toBe(BadgeFormsModuleResult[1].min + BadgeMinWidthModule({
			displayName = "Ann",
			username = "user",
			isVerified = true,
			hasRobloxSubscription = true
		}, Tokens) - BadgeMinWidthModule({
			displayName = "Ann",
			username = "user",
			isVerified = false,
			hasRobloxSubscription = false
		}, Tokens))
	end)
end)