local Parent = script:FindFirstAncestor("AppShell").Parent
local SignalsModule = require(Parent.Signals)
local AppShellDialogContentHeld = require(Parent.Host.HostScope).declare("AppShell.dialogContent.held", function()
	return {}
end)

local function heldOf(Key)
	-- upvalues: AppShellDialogContentHeld (copy), SignalsModule (copy)
	local GetResult = AppShellDialogContentHeld.get()
	local GetResultEntry = GetResult[Key]
	
	if GetResultEntry == nil then
		local Signal, Signal2 = SignalsModule.createSignal({ source = nil })
		local config = { get = Signal, set = Signal2 }
		GetResult[Key] = config
		
		return config
	else
		return GetResultEntry
	end
end

local function contentOf(p1, p2)
	-- upvalues: heldOf (copy)
	local SourceFunction = heldOf(p1).get(p2).source
	
	return if SourceFunction == nil then nil else SourceFunction(p2)
end

return table.freeze({
	hold = function(p1, Source)
		-- upvalues: heldOf (copy)
		local HeldOfResult = heldOf(p1)
		local config = { source = Source }
		HeldOfResult.set(config)
		
		return function()
			-- upvalues: HeldOfResult (copy), config (copy)
			if HeldOfResult.get(false) == config then
				HeldOfResult.set({ source = nil })
			end
		end
	end,
	contentOf = contentOf,
	getterOf = function(p1)
		-- upvalues: SignalsModule (copy), contentOf (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: contentOf (upval), p1 (copy)
			return contentOf(p1, p2)
		end)
	end,
	propsWith = function(p1, p2)
		local Size = if p2 == nil then nil else p2.size
		local Tbl = p1 or {}
		
		if Size == "Small" or Size == "Medium" or Size == "Large" then
			local Copy = table.clone(Tbl)
			Copy.size = Size
			
			return Copy
		else
			return Tbl
		end
	end
})