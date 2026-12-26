-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local SignalsModule = require(script:FindFirstAncestor("ProgressLoading").Parent.Signals)
local GetIsPregameLoadingModule = require(script.Parent.getIsPregameLoading)
local Signal, Signal2 = SignalsModule.createSignal({})
local Computed = SignalsModule.createComputed(function(p1): boolean
	-- upvalues: Signal (copy)
	return next(Signal(p1)) ~= nil
end)

local function noop() end

return {
	block = function(Key)
		-- upvalues: GetIsPregameLoadingModule (copy), noop (copy), Signal (copy), Signal2 (copy)
		if GetIsPregameLoadingModule(false) then
			local T = {}
			local Copy = table.clone(Signal(false))
			Copy[Key] = T
			Signal2(Copy)
			
			return function()
				-- upvalues: Signal (upval), Key (copy), T (copy), Signal2 (upval)
				local SignalResult = Signal(false)
				
				if SignalResult[Key] == T then
					local Copy = table.clone(SignalResult)
					Copy[Key] = nil
					Signal2(Copy)
				end
			end
		else
			warn(`PregameSwitchBlockers: {Key} tried to block the switch to the game outside a pre-game load; ignored`)
			
			return noop
		end
	end,
	clear = function()
		-- upvalues: Signal (copy), Signal2 (copy)
		if next(Signal(false)) ~= nil then
			Signal2({})
		end
	end,
	getIsBlocked = Computed
}