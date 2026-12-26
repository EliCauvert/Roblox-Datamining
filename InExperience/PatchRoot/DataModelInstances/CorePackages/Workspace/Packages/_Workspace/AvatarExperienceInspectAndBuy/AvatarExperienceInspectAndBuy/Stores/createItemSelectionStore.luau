-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.AXCommon)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal({})
	local T = {}
	
	return {
		getItemDataMap = Signal,
		getItemData = function(Key)
			-- upvalues: T (copy), SignalsModule (upval), Signal (copy)
			if T[Key] == nil then
				T[Key] = SignalsModule.createComputed(function(p1)
					-- upvalues: Signal (upval), Key (copy)
					return Signal(p1)[Key]
				end)
			end
			return T[Key]
		end,
		setItemData = function(Key, p1)
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			Copy[Key] = p1
			Signal2(Copy)
		end,
		clearItemData = function(Key)
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			Copy[Key] = nil
			Signal2(Copy)
		end,
		clearAll = function()
			-- upvalues: Signal2 (copy)
			Signal2({})
		end
	}
end