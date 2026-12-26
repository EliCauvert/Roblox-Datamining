-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local _ = require(ViewRecycler.Core.Types)
local CreateEventModule = require(ViewRecycler.Internal.createEvent)

return function(Callback1, Callback2, Callback3, Callback)
	-- upvalues: CreateEventModule (copy)
	local EventModule = CreateEventModule()
	local Count = 0
	local List = {}
	local v1 = nil
	
	local function flush()
		-- upvalues: v1 (ref), List (ref), EventModule (copy), Callback1 (copy)
		local PreviousItemCount = v1
		local Changes = List
		List = {}
		v1 = nil
		EventModule.fire({
			changes = Changes,
			previousItemCount = PreviousItemCount,
			itemCount = Callback1()
		})
	end
	
	local function queueChanges(List1, p1) --[[ Line: 38 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: List (ref), v1 (ref)
		if #List == 0 then
			v1 = p1
		end
		for _, Value in List1 do
			table.insert(List, Value)
		end
	end
	
	return {
		subscribe = EventModule.connect,
		emit = function(p2, p3)
			-- upvalues: List (ref), v1 (ref), Count (ref), flush (copy), queueChanges (copy)
			local List1 = { p2 }
			queueChanges(List1, p3)
			if Count == 0 then
				flush()
			end
		end,
		emitMany = function(p2, p3)
			-- upvalues: List (ref), v1 (ref), Count (ref), flush (copy), queueChanges (copy)
			queueChanges(p2, p3)
			if Count == 0 then
				flush()
			end
		end,
		transaction = function(Callback1)
			-- upvalues: Callback2 (copy), List (ref), v1 (ref), Count (ref), Callback3 (copy), Callback (copy), flush (copy)
			local CallbackResult = Callback2()
			local Copy = table.clone(List)
			local v2 = v1
			Count += 1
			local Packed = table.pack(pcall(function(): boolean
				-- upvalues: Callback1 (copy)
				Callback1()
				
				return true
			end))
			Count -= 1
			
			if not Packed[1] then
				Callback3(CallbackResult)
				List = Copy
				v1 = v2
				error(Packed[2], 0)
			end
			if Callback ~= nil then
				Callback(CallbackResult)
			end
			if Count == 0 and #List > 0 then
				flush()
			end
		end
	}
end