-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local _ = require(script.Parent.ReactInternalTypes)
local Current = {}
local Currents = {}
local T = if ReactGlobalsModule.__DEV__ then {} else nil
local Index = 0

return {
	createCursor = function(Current)
		return { current = Current }
	end,
	isEmpty = function(): boolean
		-- upvalues: Index (ref)
		return Index == 0
	end,
	pop = function(p1, p2)
		-- upvalues: Index (ref), ReactGlobalsModule (copy), Console (copy), T (ref), Currents (copy), Current (copy)
		if not (Index < 1) then
			if ReactGlobalsModule.__DEV__ and p2 ~= T[Index] then
				Console.error("Unexpected Fiber popped.")
			end
			local Current1 = Currents[Index]
			
			if Current1 == Current then
				p1.current = nil
			else
				p1.current = Current1
			end
			Currents[Index] = nil
			
			if ReactGlobalsModule.__DEV__ then
				T[Index] = nil
			end
			Index -= 1
		elseif ReactGlobalsModule.__DEV__ then
			Console.error("Unexpected pop.")
		end
	end,
	push = function(p1, Current1, p2)
		-- upvalues: Index (ref), Currents (copy), Current (copy), ReactGlobalsModule (copy), T (ref)
		Index += 1
		local Current2 = p1.current
		
		if Current2 == nil then
			Currents[Index] = Current
		else
			Currents[Index] = Current2
		end
		if ReactGlobalsModule.__DEV__ then
			T[Index] = p2
		end
		p1.current = Current1
	end,
	checkThatStackIsEmpty = function()
		-- upvalues: ReactGlobalsModule (copy), Index (ref), Console (copy)
		if ReactGlobalsModule.__DEV__ and Index ~= 0 then
			Console.error("Expected an empty stack. Something was not reset properly.")
		end
	end,
	resetStackAfterFatalErrorInDev = function()
		-- upvalues: ReactGlobalsModule (copy), Index (ref), Currents (copy), T (ref)
		if ReactGlobalsModule.__DEV__ then
			Index = 0
			table.clear(Currents)
			table.clear(T)
		end
	end
}