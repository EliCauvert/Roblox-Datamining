local Parent = script:FindFirstAncestor("PageRuntime").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local CreateAutoRefreshModule = require(script.Parent.createAutoRefresh)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function setup(p1)
	-- upvalues: Callback (copy), SignalsModule (copy), CreateAutoRefreshModule (copy)
	local CallbackResult = Callback()
	local Largest = 0
	local List = {}
	local Signal, Signal2 = SignalsModule.createSignal(true)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	local UpdatedAt = if p1 and p1.hasData == false then nil else 0
	local IsIsInFlight: boolean = p1 ~= nil and p1.isInFlight == true
	local IsFails: boolean = p1 ~= nil and p1.fails == true
	local Calls = {}
	
	return {
		host = CallbackResult,
		auto = CreateAutoRefreshModule({
			intervalSec = 100,
			clock = {
				now = function()
					-- upvalues: Largest (ref)
					return Largest
				end,
				delay = function(p2, Callback)
					-- upvalues: Largest (ref), List (copy)
					local config = {
						isCancelled = false,
						at = Largest + p2,
						callback = Callback
					}
					table.insert(List, config)
					
					return function()
						-- upvalues: config (copy)
						config.isCancelled = true
					end
				end
			},
			input = { requestIntent = "autoRefresh" },
			isActive = Signal,
			track = function(p2)
				-- upvalues: Signal1 (copy)
				Signal1(p2)
			end,
			updatedAt = function()
				-- upvalues: UpdatedAt (ref)
				return UpdatedAt
			end,
			isInFlight = function()
				-- upvalues: IsIsInFlight (ref)
				return IsIsInFlight
			end,
			refresh = function(Cause, Input)
				-- upvalues: Calls (copy), IsFails (copy), UpdatedAt (ref), Largest (ref), Signal2_1 (copy), Signal1 (copy)
				table.insert(Calls, { cause = Cause, input = Input })
				
				if IsFails then
					return {
						catch = function(p2, Callback: (any) -> ())
							Callback("down")
							
							return p2
						end,
						finally = function(p2, Callback: () -> ())
							Callback()
							
							return p2
						end
					}
				else
					UpdatedAt = Largest
					Signal2_1(Signal1(false) + 1)
					
					return {
						catch = function(p2)
							return p2
						end,
						finally = function(p2, Callback: () -> ())
							Callback()
							
							return p2
						end
					}
				end
			end
		}),
		calls = Calls,
		advanceTo = function(p2)
			-- upvalues: List (copy), Largest (ref)
			while true do
				local v1 = nil
				for _, value in List do
					if not value.isCancelled and value.at <= p2 and (v1 == nil or value.at < v1.at) then
						v1 = value
					end
				end
				if v1 == nil then break end
				v1.isCancelled = true
				Largest = math.max(Largest, v1.at)
				v1.callback()
			end
			Largest = p2
		end,
		live = function(): number
			-- upvalues: List (copy)
			local Count = 0
			
			for _, value in List do
				if not value.isCancelled then
					Count += 1
				end
			end
			return Count
		end,
		setActive = Signal2,
		setInFlight = function(Value)
			-- upvalues: IsIsInFlight (ref)
			IsIsInFlight = Value
		end,
		setUpdatedAt = function(Value)
			-- upvalues: UpdatedAt (ref), Signal2_1 (copy), Signal1 (copy)
			UpdatedAt = Value
			Signal2_1(Signal1(false) + 1)
		end
	}
end

DescribeFunction("createAutoRefresh", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("refreshes one interval after the data was updated, with the declared input", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.advanceTo(99)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.advanceTo(100)
		ExpectFunction(#SetupResult.calls).toBe(1)
		ExpectFunction(SetupResult.calls[1].cause).toBe("auto")
		ExpectFunction(SetupResult.calls[1].input.requestIntent).toBe("autoRefresh")
	end)
	ItFunction("counts from the new update after a refresh: the next one is a full interval later", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.advanceTo(100)
		SetupResult.advanceTo(199)
		ExpectFunction(#SetupResult.calls).toBe(1)
		SetupResult.advanceTo(200)
		ExpectFunction(#SetupResult.calls).toBe(2)
	end)
	ItFunction("arms no timer while the page has no data and counts from the data once it arrives", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ hasData = false })
		SetupResult.advanceTo(300)
		ExpectFunction(SetupResult.live()).toBe(0)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.setUpdatedAt(300)
		SetupResult.advanceTo(399)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.advanceTo(400)
		ExpectFunction(#SetupResult.calls).toBe(1)
	end)
	ItFunction("retries one interval after a failed attempt, not at once", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ fails = true })
		SetupResult.advanceTo(100)
		ExpectFunction(#SetupResult.calls).toBe(1)
		SetupResult.advanceTo(199)
		ExpectFunction(#SetupResult.calls).toBe(1)
		SetupResult.advanceTo(200)
		ExpectFunction(#SetupResult.calls).toBe(2)
	end)
	ItFunction("keeps no timer while covered and runs a due refresh at once on uncover", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.setActive(false)
		ExpectFunction(SetupResult.live()).toBe(0)
		SetupResult.advanceTo(300)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.setActive(true)
		ExpectFunction(#SetupResult.calls).toBe(1)
	end)
	ItFunction("on uncover before it is due waits only for the rest of the interval", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.advanceTo(40)
		SetupResult.setActive(false)
		SetupResult.advanceTo(70)
		SetupResult.setActive(true)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.advanceTo(100)
		ExpectFunction(#SetupResult.calls).toBe(1)
	end)
	ItFunction("starts no send while one is in flight and counts the skipped attempt as an attempt", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup({ isInFlight = true })
		SetupResult.advanceTo(100)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.setInFlight(false)
		SetupResult.advanceTo(199)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.advanceTo(200)
		ExpectFunction(#SetupResult.calls).toBe(1)
	end)
	ItFunction("drops its timer when the data goes missing and counts from the new data", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.advanceTo(50)
		SetupResult.setUpdatedAt(nil)
		ExpectFunction(SetupResult.live()).toBe(0)
		SetupResult.advanceTo(300)
		ExpectFunction(#SetupResult.calls).toBe(0)
		SetupResult.setUpdatedAt(300)
		SetupResult.advanceTo(400)
		ExpectFunction(#SetupResult.calls).toBe(1)
	end)
	ItFunction("leaves no timer after dispose", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult = setup()
		SetupResult.auto.dispose()
		ExpectFunction(SetupResult.live()).toBe(0)
		SetupResult.advanceTo(200)
		ExpectFunction(#SetupResult.calls).toBe(0)
	end)
end)