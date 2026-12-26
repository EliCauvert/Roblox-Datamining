-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local Players = game:GetService("Players")
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local HttpRequestModule = require(script.Parent.HttpRequest)
local _ = require(RobloxSubscriptionPurchaseApp.types)
local Callback = nil

local function parseEvaluationValue(Key)
	-- upvalues: Callback (ref)
	if type(Key) ~= "table" then
		return nil
	elseif Key.boolValue ~= nil then
		return Key.boolValue
	elseif Key.stringValue ~= nil then
		return Key.stringValue
	elseif Key.doubleValue ~= nil then
		return Key.doubleValue
	elseif Key.int64Value ~= nil then
		return tonumber(Key.int64Value) or Key.int64Value
	elseif Key.mapValue == nil then
		return Key
	else
		return Callback(Key.mapValue)
	end
end

Callback = function(MapValue)
	-- upvalues: parseEvaluationValue (copy)
	if type(MapValue) ~= "table" then
		return nil
	end
	local Entries = MapValue.entries
	
	if Entries == nil then
		return {}
	end
	if type(Entries) ~= "table" then
		return nil
	end
	local T = {}
	
	for _, Entry in Entries do
		if type(Entry) ~= "table" then
			return nil
		end
		local ParseEvaluationValueResult = parseEvaluationValue(Entry.key)
		
		if type(ParseEvaluationValueResult) ~= "string" then
			return nil
		end
		local ParseEvaluationValueResult1 = parseEvaluationValue(Entry.value)
		
		if ParseEvaluationValueResult1 == nil then
			return nil
		end
		T[ParseEvaluationValueResult] = ParseEvaluationValueResult1
	end
	return T
end

local function findMembershipResult(p1)
	if type(p1) ~= "table" then
		return nil
	end
	local EvaluationResponses = p1.evaluationResponses
	
	if type(EvaluationResponses) ~= "table" then
		return nil
	end
	for _, EvaluationRespons in EvaluationResponses do
		if type(EvaluationRespons) == "table" then
			local Request = EvaluationRespons.request
			
			if type(Request) == "table" and Request.fullFeatureName == "subscriptions/PlusSubscription.RobloxSubscriptionMembership" then
				return EvaluationRespons.result
			end
		end
	end
	return nil
end

return function()
	-- upvalues: Players (copy), PromiseModule (copy), HttpRequestModule (copy), Url (copy), findMembershipResult (copy), Callback (ref)
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer == nil then
		return PromiseModule.resolve(nil)
	else
		return HttpRequestModule.new():post(Url.APIS_URL .. "access-management/v2/feature-evaluation", {
			{
				featureName = "RobloxSubscriptionMembership",
				namespace = "subscriptions/PlusSubscription",
				userId = LocalPlayer.UserId
			}
		}):andThen(function(Result)
			-- upvalues: findMembershipResult (upval), Callback (upval)
			local MembershipResult = findMembershipResult(Result)
			
			if type(MembershipResult) ~= "table" then
				return nil
			elseif MembershipResult.errorValue == nil then
				return Callback(MembershipResult.mapValue)
			else
				return nil
			end
		end):catch(function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve(nil)
		end)
	end
end