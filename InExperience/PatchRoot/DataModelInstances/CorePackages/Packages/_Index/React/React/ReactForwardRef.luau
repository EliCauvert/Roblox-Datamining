-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local Console = require(Parent.Shared).console
local ReactSymbols = require(Parent.Shared).ReactSymbols
local _ = require(Parent.Shared)
local ReactForwardRefType = ReactSymbols.REACT_FORWARD_REF_TYPE
local ReactMemoType = ReactSymbols.REACT_MEMO_TYPE

return {
	forwardRef = function(Render)
		-- upvalues: ReactGlobalsModule (copy), ReactMemoType (copy), Console (copy), ReactForwardRefType (copy)
		if ReactGlobalsModule.__DEV__ then
			if typeof(Render) == "table" and Render["$$typeof"] == ReactMemoType then
				Console.error("forwardRef requires a render function but received a `memo` component. Instead of forwardRef(memo(...)), use memo(forwardRef(...)).")
			elseif typeof(Render) == "function" then
				local DebugInfo, _ = debug.info(Render, "a")
				
				if DebugInfo ~= 0 and DebugInfo ~= 2 then
					Console.error("forwardRef render functions accept exactly two parameters: props and ref. %s", if DebugInfo == 1 then "Did you forget to use the ref parameter?" else "Any additional parameter will be undefined.")
				end
			else
				Console.error("forwardRef requires a render function but was given %s.", (typeof(Render)))
			end
		end
		local Map = { ["$$typeof"] = ReactForwardRefType, render = Render }
		
		if ReactGlobalsModule.__DEV__ then
			local v1 = nil
			setmetatable(Map, {
				__index = function(p1, p2)
					-- upvalues: v1 (ref)
					return if p2 == "displayName" then v1 else rawget(p1, p2)
				end,
				__newindex = function(p1, p2, p3)
					-- upvalues: v1 (ref)
					if p2 == "displayName" then
						v1 = p3
					else
						rawset(p1, p2, p3)
					end
				end
			})
		end
		return Map
	end
}