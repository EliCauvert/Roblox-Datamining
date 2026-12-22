local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local SignalsModule = require(Parent.Signals)
local SignalsExperimentalModule = require(Parent.SignalsExperimental)

local function _(p1)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(HttpService.JSONDecode, HttpService, p1)
	
	return if Success and type(Result) == "table" and #Result == 0 then Result else nil
end

return function(p1, Callback: (any) -> ())
	-- upvalues: HttpService (copy), SignalsModule (copy), SignalsExperimentalModule (copy)
	local StoreKeyResult = p1.storeKey()
	local v1 = nil
	local t = {}
	local Item = p1.getItem(StoreKeyResult)
	
	if Item ~= nil and Item ~= "" then
		v1 = Item
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, Item)
		local Result1 = if Success and type(Result) == "table" and #Result == 0 then Result else nil
		
		if Result1 == nil then
			Callback(`[RobloxAppHost] the app policy at {StoreKeyResult} is not a JSON object; every policy is unset`)
		else
			t = Result1
		end
	end
	local Signal, Signal2 = SignalsModule.createSignal(t)
	local Signal1, Signal2_1 = SignalsModule.createSignal(p1.storeUserId())
	
	local function onBody(p2)
		-- upvalues: v1 (ref), HttpService (upval), Callback (copy), StoreKeyResult (ref), Signal2 (copy)
		if p2 == v1 or p2 == "" then return end
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, p2)
		local Result1 = if Success and type(Result) == "table" and #Result == 0 then Result else nil
		
		if Result1 == nil then
			Callback(`[RobloxAppHost] the app policy written at {StoreKeyResult} is not a JSON object; the last policy stays`)
			
			return
		else
			v1 = p2
			Signal2(Result1)
		end
	end
	
	local BindAndFireResult = p1.bindAndFire(StoreKeyResult, onBody)
	p1.onStoreKeyChanged(function()
		-- upvalues: p1 (copy), StoreKeyResult (ref), BindAndFireResult (ref), HttpService (upval), v1 (ref), SignalsExperimentalModule (upval), Signal2 (copy), Signal2_1 (copy), Callback (copy), onBody (copy)
		local StoreKeyResult1 = p1.storeKey()
		
		if StoreKeyResult1 == StoreKeyResult then return end
		BindAndFireResult()
		StoreKeyResult = StoreKeyResult1
		local Item = p1.getItem(StoreKeyResult)
		local IsNotItemMatch: boolean = Item ~= nil and Item ~= ""
		local v2 = nil
		
		if Item == nil or not IsNotItemMatch then
			v2 = nil
		else
			local Success, Result = pcall(HttpService.JSONDecode, HttpService, Item)
			v2 = if Success and type(Result) == "table" and #Result == 0 then Result else nil
		end
		v1 = if IsNotItemMatch then Item else nil
		SignalsExperimentalModule.batch(function()
			-- upvalues: v2 (copy), Signal2 (upval), Signal2_1 (upval), p1 (upval)
			if v2 ~= nil then
				Signal2(v2)
			end
			Signal2_1(p1.storeUserId())
		end)
		
		if IsNotItemMatch and v2 == nil then
			Callback(`[RobloxAppHost] the app policy at {StoreKeyResult} is not a JSON object; the last policy stays`)
		end
		BindAndFireResult = p1.bindAndFire(StoreKeyResult, onBody)
	end)
	
	return {
		policy = function(p2, p3)
			-- upvalues: Signal (copy)
			return Signal(p3)[p2]
		end,
		policyUserId = Signal1
	}
end