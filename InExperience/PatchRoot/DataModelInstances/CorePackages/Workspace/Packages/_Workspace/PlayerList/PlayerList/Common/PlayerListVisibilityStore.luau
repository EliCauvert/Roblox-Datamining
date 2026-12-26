-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local SignalsModule = require(script.Parent.Parent.Parent.Signals)
local Signal, Signal2 = SignalsModule.createSignal(true)
local ShouldPersistVisibility = false

local function setShouldPersistVisibility(Value)
	-- upvalues: ShouldPersistVisibility (ref)
	ShouldPersistVisibility = Value
end

local function setVisible(PlayerListVisible)
	-- upvalues: Signal2 (copy), ShouldPersistVisibility (ref)
	Signal2(PlayerListVisible)
	
	if ShouldPersistVisibility then
		UserSettings().GameSettings.PlayerListVisible = PlayerListVisible
	end
end

local Signal1, Signal2_1 = SignalsModule.createSignal({})
local TempHideSnapshot = nil

return {
	getVisible = Signal,
	setVisible = setVisible,
	setShouldPersistVisibility = setShouldPersistVisibility,
	getEffectiveVisible = SignalsModule.createComputed(function(p1): boolean
		-- upvalues: Signal (copy), Signal1 (copy)
		return Signal(p1) and next(Signal1(p1)) == nil
	end),
	setTempHide = function(p1, p2)
		-- upvalues: Signal1 (copy), Signal2_1 (copy), TempHideSnapshot (ref), Signal (copy), Signal2 (copy)
		local NoNextEntry = next(Signal1(false)) == nil
		Signal2_1(function(Tbl)
			-- upvalues: p1 (copy), p2 (copy)
			local Copy = table.clone(Tbl)
			Copy[p1] = if p2 then true else nil
			
			return Copy
		end)
		local NoNextEntry1 = next(Signal1(false)) == nil
		
		if NoNextEntry and not NoNextEntry1 then
			TempHideSnapshot = Signal(false)
			
			return
		end
		if not NoNextEntry and NoNextEntry1 and TempHideSnapshot ~= nil then
			local TempHideSnapshot1 = TempHideSnapshot
			TempHideSnapshot = nil
			
			if Signal(false) ~= TempHideSnapshot1 then
				Signal2(TempHideSnapshot1)
			end
		end
	end,
	setTempHideSnapshot = function(Value)
		-- upvalues: TempHideSnapshot (ref)
		if TempHideSnapshot ~= nil then
			TempHideSnapshot = Value
		end
	end,
	reset = function()
		-- upvalues: ShouldPersistVisibility (ref), TempHideSnapshot (ref), Signal2_1 (copy), Signal2 (copy)
		ShouldPersistVisibility = false
		TempHideSnapshot = nil
		Signal2_1({})
		Signal2(true)
	end
}