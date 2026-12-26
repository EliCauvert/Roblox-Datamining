-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ReactModule = require(Parent.React)
local UseRefCacheFunction = require(Parent.ReactUtils).useRefCache
local _ = require(Foundation.Components.Types)

return function(List, Gui, Callback)
	-- upvalues: UseRefCacheFunction (copy), ReactModule (copy)
	local UseRefCacheResult = UseRefCacheFunction()
	local Item = List[1]
	local UseResult = ReactModule.useCallback(function(FirstSlotId)
		-- upvalues: UseRefCacheResult (copy), Item (copy), Callback (copy)
		local UseRefCacheResultEntry = UseRefCacheResult[FirstSlotId]
		
		return if Item == FirstSlotId and Callback ~= nil then function(Current)
			-- upvalues: UseRefCacheResultEntry (copy), Callback (upval)
			UseRefCacheResultEntry.current = Current
			Callback(Current)
		end else UseRefCacheResultEntry
	end, { Item, Callback, UseRefCacheResult })
	local UseResult1 = ReactModule.useCallback(function(Value)
		-- upvalues: List (copy), UseRefCacheResult (copy), Gui (copy)
		local FoundIndex: number? = table.find(List, Value)
		
		return if FoundIndex == nil then { Selectable = false, ref = UseRefCacheResult[Value] } else {
			Selectable = true,
			ref = UseRefCacheResult[Value],
			NextSelectionLeft = if FoundIndex > 1 then UseRefCacheResult[List[FoundIndex - 1]] else nil,
			NextSelectionRight = if FoundIndex < #List then UseRefCacheResult[List[FoundIndex + 1]] else nil,
			NextSelectionUp = Gui and Gui.NextSelectionUp,
			NextSelectionDown = Gui and Gui.NextSelectionDown
		}
	end, { List, UseRefCacheResult, Gui })
	
	return ReactModule.useMemo(function()
		-- upvalues: Item (copy), UseResult1 (copy), UseResult (copy)
		return {
			firstSlotId = Item,
			getSlotBindings = UseResult1,
			getSlotRef = UseResult
		}
	end, { Item, UseResult1, UseResult })
end