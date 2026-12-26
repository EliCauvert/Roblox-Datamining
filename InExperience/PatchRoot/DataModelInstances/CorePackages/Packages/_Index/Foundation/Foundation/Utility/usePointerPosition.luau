-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local WrappersModule = require(Foundation.Utility.Wrappers)
local Signal = WrappersModule.Signal
local Connection = WrappersModule.Connection

return function(p1)
	-- upvalues: ReactModule (copy), Signal (copy), Connection (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Vector2.zero)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseBindingResult2 (copy), Signal (upval), Connection (upval)
		if not p1 then return end
		local function setPositionFromInput(p2)
			-- upvalues: UseBindingResult2 (upval)
			if p2.Position.X > 0 or p2.Position.Y > 0 then
				UseBindingResult2(Vector2.new(p2.Position.X, p2.Position.Y))
			end
		end
		
		local List = {
			Signal.Connect(p1.InputBegan, setPositionFromInput),
			Signal.Connect(p1.InputChanged, setPositionFromInput),
			Signal.Connect(p1.InputEnded, setPositionFromInput)
		}
		
		return function()
			-- upvalues: List (copy), Connection (upval)
			for _, Value in List do
				Connection.Disconnect(Value)
			end
		end
	end, { p1 })
	
	return UseBindingResult
end