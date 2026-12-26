-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local CryoModule = require(Parent.Cryo)
local SignalsModule = require(Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy), CryoModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local T = {}
	
	return {
		getStaleSearchUuids = Signal,
		getRemovedItemIds = function(p1)
			-- upvalues: T (copy)
			return T[p1]
		end,
		isSearchUuidStale = function(p1): boolean
			-- upvalues: Signal (copy)
			return Signal(false)[p1] == true
		end,
		markSearchUuidStale = function(Key, Tbl)
			-- upvalues: T (copy), CryoModule (upval), Signal (copy), Signal2 (copy)
			if Tbl then
				local Entry = T[Key]
				
				if Entry then
					for _, Value in Tbl do
						if not CryoModule.List.find(Entry, Value) then
							Entry[#Entry + 1] = Value
						end
					end
				else
					T[Key] = table.clone(Tbl)
				end
			end
			if Signal(false)[Key] ~= true then
				Signal2(CryoModule.Dictionary.join(Signal(false), { [Key] = true }))
			end
		end,
		clearSearchUuidStale = function(Key)
			-- upvalues: T (copy), Signal (copy), Signal2 (copy), CryoModule (upval)
			T[Key] = nil
			
			if Signal(false)[Key] == true then
				Signal2(CryoModule.Dictionary.join(Signal(false), { [Key] = CryoModule.None }))
			end
		end
	}
end