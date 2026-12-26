-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local MyStatsExperienceSearchDebounceMs = game:DefineFastInt("MyStatsExperienceSearchDebounceMs", 200)

return function(p1)
	-- upvalues: MyStatsExperienceSearchDebounceMs (copy), SignalsModule (copy), SignalsReactModule (copy)
	local p2 = p1 or {}
	local DebounceMs = p2.debounceMs or MyStatsExperienceSearchDebounceMs
	local Schedule = p2.schedule or task.delay
	local Cancel = p2.cancel or task.cancel
	local Signal, Signal2 = SignalsModule.createSignal("")
	local Signal1, Signal2_1 = SignalsModule.createSignal("")
	local Signal3, Signal2_2 = SignalsModule.createSignal(false)
	local Computed = SignalsModule.createComputed(function(p3): boolean
		-- upvalues: Signal3 (copy), Signal (copy)
		return Signal3(p3) and Signal(p3) == ""
	end)
	local v1 = nil
	
	local function cancelPending() --[[ Line: 82 | Recovered 4 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), Cancel (copy)
		if v1 ~= nil then
			pcall(Cancel, v1)
			v1 = nil
		end
	end
	
	return {
		getDraftQuery = Signal,
		useDraftQuery = function()
			-- upvalues: SignalsReactModule (upval), Signal (copy)
			return SignalsReactModule.useSignalState(Signal)
		end,
		getDebouncedQuery = Signal1,
		useDebouncedQuery = function()
			-- upvalues: SignalsReactModule (upval), Signal1 (copy)
			return SignalsReactModule.useSignalState(Signal1)
		end,
		getIsSearchActive = Signal3,
		useIsSearchActive = function()
			-- upvalues: SignalsReactModule (upval), Signal3 (copy)
			return SignalsReactModule.useSignalState(Signal3)
		end,
		getShowEmptyState = Computed,
		useShowEmptyState = function()
			-- upvalues: SignalsReactModule (upval), Computed (copy)
			return SignalsReactModule.useSignalState(Computed)
		end,
		setQuery = function(p3)
			-- upvalues: Signal2 (copy), v1 (ref), Cancel (copy), Signal1 (copy), DebounceMs (copy), Schedule (copy), Signal2_1 (copy), cancelPending (copy)
			Signal2(p3)
			cancelPending()
			if p3 ~= Signal1() then
				v1 = Schedule(DebounceMs / 1000, function()
					-- upvalues: v1 (upval), Signal2_1 (upval), p3 (copy)
					v1 = nil
					Signal2_1(p3)
				end)
			end
		end,
		setIsSearchActive = Signal2_2,
		beginSearch = function()
			-- upvalues: Signal2_2 (copy)
			Signal2_2(true)
		end,
		endSearch = function()
			-- upvalues: v1 (ref), Cancel (copy), Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy), cancelPending (copy)
			cancelPending()
			Signal2("")
			Signal2_1("")
			Signal2_2(false)
		end,
		endSearchIfEmpty = function()
			-- upvalues: Signal (copy), Signal2_2 (copy)
			if Signal() == "" then
				Signal2_2(false)
			end
		end,
		clear = function()
			-- upvalues: v1 (ref), Cancel (copy), Signal2 (copy), Signal2_1 (copy), cancelPending (copy)
			cancelPending()
			Signal2("")
			Signal2_1("")
		end,
		destroy = function()
			-- upvalues: v1 (ref), Cancel (copy), cancelPending (copy)
			cancelPending()
		end
	}
end