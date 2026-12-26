-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local SignalsModule = require(script:FindFirstAncestor("System").Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal
local CreateEffectFunction = SignalsModule.createEffect
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: Module (copy), CreateSignalFunction (copy), CreateEffectFunction (copy)
	local Meta = setmetatable({}, Module)
	local DefaultVisible = false
	local DefaultEnabled = false
	
	if p1 then
		DefaultVisible = p1.defaultVisible
		DefaultEnabled = p1.defaultEnabled
	end
	local Signal, Signal2 = CreateSignalFunction(DefaultVisible)
	local Signal1, Signal2_1 = CreateSignalFunction(DefaultEnabled)
	Meta.getVisible = Signal
	Meta.setVisible = Signal2
	Meta.getEnabled = Signal1
	Meta.setEnabled = Signal2_1
	local List = {}
	local List1 = {}
	local Effect = CreateEffectFunction(function(p2)
		-- upvalues: Signal (copy), Meta (copy), List (copy), Signal2 (copy)
		local SignalResult = Signal(p2)
		
		if Meta.getEnabled(false) then
			local v1 = nil
			for _, Value in List do
				v1 = Value(SignalResult)
				
				if type(v1) == "boolean" and v1 ~= SignalResult then
					Signal2(v1)
					break
				end
			end
		end
	end)
	local Effect1 = CreateEffectFunction(function(p3)
		-- upvalues: Signal1 (copy), List1 (copy)
		local SignalResult = Signal1(p3)
		
		for _, Value in List1 do
			Value(SignalResult)
		end
	end)
	
	function Meta:dispose()
		-- upvalues: Effect (copy), Effect1 (copy)
		Effect()
		Effect1()
	end
	
	function Meta:onVisibilityChanged(Value)
		-- upvalues: List (copy)
		table.insert(List, Value)
		
		return function()
			-- upvalues: List (upval), Value (copy)
			local FoundIndex: number? = table.find(List, Value)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	end
	
	function Meta:onEnabledChanged(Callback: (any) -> ())
		-- upvalues: List1 (copy), Signal1 (copy)
		table.insert(List1, Callback)
		Callback(Signal1(false))
		
		return function()
			-- upvalues: List1 (upval), Callback (copy)
			local FoundIndex: number? = table.find(List1, Callback)
			
			if FoundIndex then
				table.remove(List1, FoundIndex)
			end
		end
	end
	
	return Meta
end

return Module