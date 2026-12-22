local AppSdui = script:FindFirstAncestor("AppSdui")
local Parent = AppSdui.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CryoModule = require(Parent.Cryo)
local SduiDataBinderModule = require(Parent.SduiBuilder.SduiDataBinder)
local SignalsModule = require(Parent.Signals)
local HydrationSourcesModule = require(AppSdui.Generated.HydrationSources)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local list = {
	"id", "name", "root_place_id", "player_count", "rating_text_formatted_brief",
	"icon"
}
local list1 = {
	"id", "name", "root_place_id", "player_count", "rating_text_formatted_brief",
	"icon", "game_age_display_name"
}

local function payload(p1, List)
	local config = {
		name = "Brookhaven",
		root_place_id = 4924922222,
		player_count = 512,
		total_up_votes = "90",
		total_down_votes = "10",
		id = tonumber(p1),
		game_age_display_name = if table.find(List, "game_age_display_name") then "Minimal" else nil,
		refund_article_id = if table.find(List, "refund_policy_learn_more_url") then "360045" else nil
	}
	
	for i, value in table.clone(config) do
		config[string.gsub(i, "_(%l)", string.upper)] = value
	end
	return { universe = { [p1] = config } }
end

local function count(p2)
	-- upvalues: SignalsModule (copy), CryoModule (copy)
	local config = { computeds = 0, signals = 0, effects = 0, joins = 0 }
	local config1 = {
		computeds = SignalsModule.createComputed,
		signals = SignalsModule.createSignal,
		effects = SignalsModule.createEffect,
		joins = CryoModule.Dictionary.join
	}
	
	function SignalsModule.createComputed(...)
		-- upvalues: config (copy), config1 (copy)
		config.computeds += 1
		
		return config1.computeds(...)
	end
	
	function SignalsModule.createSignal(...)
		-- upvalues: config (copy), config1 (copy)
		config.signals += 1
		
		return config1.signals(...)
	end
	
	function SignalsModule.createEffect(...)
		-- upvalues: config (copy), config1 (copy)
		config.effects += 1
		
		return config1.effects(...)
	end
	
	function CryoModule.Dictionary.join(...)
		-- upvalues: config (copy), config1 (copy)
		config.joins += 1
		
		return config1.joins(...)
	end
	
	local Success, Result = pcall(p2)
	SignalsModule.createComputed = config1.computeds
	SignalsModule.createSignal = config1.signals
	SignalsModule.createEffect = config1.effects
	CryoModule.Dictionary.join = config1.joins
	
	if not Success then
		error(Result)
	end
	return config
end

local function readTile(p2, p3)
	-- upvalues: count (copy), SduiDataBinderModule (copy)
	local t = {}
	local Count = 0
	local CountResult = count(function()
		-- upvalues: p2 (copy), t (copy), SduiDataBinderModule (upval), p3 (copy), Count (ref)
		for _, value in p2 do
			local t1 = {}
			SduiDataBinderModule.getFieldValue("universe", { "universe", value }, p3, function(Key)
				-- upvalues: t1 (copy), t (upval)
				t1[Key] = true
				t[Key] = true
				
				return function() end
			end, false)
			
			for _ in t1 do
				Count += 1
			end
		end
	end)
	local Count1 = 0
	
	for _ in t do
		Count1 += 1
	end
	return Count1, Count, CountResult, t
end

local function measure(p4)
	-- upvalues: Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), payload (copy), readTile (copy), count (copy)
	Callback()
	HydrationSourcesModule()
	SduiDataBinderModule.updateDataStores(payload("1818", p4), false)
	readTile(p4, "1818")
	local CountResult = count(function()
		-- upvalues: SduiDataBinderModule (upval), payload (upval), p4 (copy)
		SduiDataBinderModule.updateDataStores(payload("4924922222", p4), false)
	end)
	local _4924922222, _49249222222, _49249222223 = readTile(p4, "4924922222")
	local _, _, _49249222223_1 = readTile(p4, "4924922222")
	
	return _4924922222, _49249222222, _49249222223, _49249222223_1, CountResult, (count(function()
		-- upvalues: SduiDataBinderModule (upval), payload (upval), p4 (copy)
		SduiDataBinderModule.updateDataStores(payload("4924922222", p4), false)
	end))
end

DescribeFunction("a game tile's universe bindings, per tile", function()
	-- upvalues: list (copy), list1 (copy), ItFunction (copy), measure (copy), ExpectFunction (copy)
	for _, value in {
		{
			"home tile",
			list,
			6,
			4,
			2
		},
		{
			"sponsored tile",
			list1,
			8,
			6,
			3
		},
		{
			"refund link",
			{ "refund_policy_learn_more_url" },
			3,
			4,
			2
		}
	} do
		local List = value[2]
		local Dependencies = value[3]
		local FirstWriteSignals = value[4]
		local RewriteJoins = value[5]
		ItFunction(`SHOULD create no node per binding and depend on no more signals than lua-apps ({value[1]})`, function()
			-- upvalues: measure (upval), List (copy), ExpectFunction (upval), Dependencies (copy), FirstWriteSignals (copy), RewriteJoins (copy)
			local MeasureResult, MeasureResult2, MeasureResult3, MeasureResult4, MeasureResult5, MeasureResult6 = measure(List)
			ExpectFunction({
				dependencies = MeasureResult,
				computeds = MeasureResult3.computeds
			}).toEqual({ computeds = 0, dependencies = Dependencies })
			ExpectFunction(MeasureResult3.effects + MeasureResult4.computeds + MeasureResult4.signals).toBe(0)
			ExpectFunction(MeasureResult2).toBeLessThanOrEqual(#List * 2 + (if table.find(List, "refund_policy_learn_more_url") then 1 else 0))
			ExpectFunction({
				firstWriteSignals = MeasureResult5.signals,
				firstWriteJoins = MeasureResult5.joins,
				firstWriteComputeds = MeasureResult5.computeds,
				rewriteJoins = MeasureResult6.joins
			}).toEqual({
				firstWriteJoins = 0,
				firstWriteComputeds = 0,
				firstWriteSignals = FirstWriteSignals,
				rewriteJoins = RewriteJoins
			})
		end)
	end
end)
DescribeFunction("bindings of a field only hydration fills", function()
	-- upvalues: HydrationSourcesModule (copy), SduiDataBinderModule (copy), payload (copy), list1 (copy), readTile (copy), ItFunction (copy), Callback (copy), count (copy), ExpectFunction (copy)
	local list = { "summary", "refund_policy_learn_more_url" }
	
	local function warmUp()
		-- upvalues: HydrationSourcesModule (upval), SduiDataBinderModule (upval), payload (upval), list1 (upval), list (copy), readTile (upval)
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores(payload("1818", list1), false)
		SduiDataBinderModule.updateDataStores(payload("1818", list), false)
		readTile(list1, "1818")
		readTile(list, "1818")
	end
	
	ItFunction("SHOULD read GameInfo alone for a universe the client holds", function()
		-- upvalues: Callback (upval), warmUp (copy), count (upval), SduiDataBinderModule (upval), payload (upval), list (copy), readTile (upval), ExpectFunction (upval)
		Callback()
		warmUp()
		local CountResult = count(function()
			-- upvalues: SduiDataBinderModule (upval), payload (upval), list (upval)
			SduiDataBinderModule.updateDataStores(payload("4924922222", list), false)
		end)
		local _4924922222, _49249222222, _49249222223 = readTile(list, "4924922222")
		ExpectFunction({
			writeSignals = CountResult.signals,
			rewriteJoins = count(function()
				-- upvalues: SduiDataBinderModule (upval), payload (upval), list (upval)
				SduiDataBinderModule.updateDataStores(payload("4924922222", list), false)
			end).joins,
			signals = _49249222223.signals,
			computeds = _49249222223.computeds,
			dependencies = _4924922222,
			perBinding = _49249222222
		}).toEqual({
			writeSignals = 4,
			rewriteJoins = 2,
			signals = 0,
			computeds = 0,
			dependencies = 3,
			perBinding = 5
		})
	end)
	ItFunction("SHOULD read GameInfo alone after an identity reset, NotReady until the reload writes", function()
		-- upvalues: Callback (upval), warmUp (copy), SduiDataBinderModule (upval), payload (upval), list (copy), readTile (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CallbackResult.set.userId(1)
		warmUp()
		SduiDataBinderModule.updateDataStores(payload("4924922222", list), false)
		CallbackResult.set.userId(2)
		local _4924922222, _49249222222, _49249222223 = readTile(list, "4924922222")
		local _, UniverseFieldValue2 = SduiDataBinderModule.getFieldValue("universe", { "universe", "summary" }, "4924922222", false, false)
		ExpectFunction({
			signals = _49249222223.signals,
			computeds = _49249222223.computeds,
			dependencies = _4924922222,
			perBinding = _49249222222,
			summaryStatus = UniverseFieldValue2
		}).toEqual({
			signals = 0,
			computeds = 0,
			dependencies = 2,
			perBinding = 4,
			summaryStatus = "NotReady"
		})
	end)
	ItFunction("SHOULD read GameInfo alone for a universe never written", function()
		-- upvalues: Callback (upval), warmUp (copy), readTile (upval), list (copy), ExpectFunction (upval)
		Callback()
		warmUp()
		local _777, _7772, _7773 = readTile(list, "777")
		ExpectFunction({
			signals = _7773.signals,
			computeds = _7773.computeds,
			dependencies = _777,
			perBinding = _7772
		}).toEqual({
			signals = 2,
			computeds = 0,
			dependencies = 2,
			perBinding = 4
		})
	end)
end)
DescribeFunction("a game tile's policy dependencies", function()
	-- upvalues: ItFunction (copy), Callback (copy), HydrationSourcesModule (copy), SduiDataBinderModule (copy), payload (copy), list (copy), readTile (copy), ExpectFunction (copy), SignalsModule (copy)
	ItFunction("SHOULD have none on a tile that is not hovered, and a policy write that changes no value runs no reader", function()
		-- upvalues: Callback (upval), HydrationSourcesModule (upval), SduiDataBinderModule (upval), payload (upval), list (upval), readTile (upval), ExpectFunction (upval), SignalsModule (upval)
		local CallbackResult = Callback({ policies = { UseRoundedCorners = true } })
		HydrationSourcesModule()
		SduiDataBinderModule.updateDataStores(payload("1818", list), false)
		readTile(list, "1818")
		SduiDataBinderModule.updateDataStores(payload("4924922222", list), false)
		local t = {}
		CallbackResult.experiments.policy("UseRoundedCorners", function(Key)
			-- upvalues: t (copy)
			t[Key] = true
			
			return function() end
		end)
		local _, _, _, _49249222224 = readTile(list, "4924922222")
		local Count = 0
		
		for i in t do
			if _49249222224[i] then
				Count += 1
			end
		end
		ExpectFunction(next(t) ~= nil).toBe(true)
		ExpectFunction(Count).toBe(0)
		local Count1 = 0
		local Computed = SignalsModule.createComputed(function(p4)
			-- upvalues: CallbackResult (copy)
			return CallbackResult.experiments.policy("UseRoundedCorners", p4)
		end)
		local Effect: () -> () = SignalsModule.createEffect(function(p4)
			-- upvalues: Count1 (ref), Computed (copy)
			Count1 += 1
			Computed(p4)
		end)
		local Count11: number = Count1
		CallbackResult.set.policies({ UseRoundedCorners = true, Other = 1 })
		ExpectFunction(Count1).toBe(Count11)
		Effect()
	end)
end)