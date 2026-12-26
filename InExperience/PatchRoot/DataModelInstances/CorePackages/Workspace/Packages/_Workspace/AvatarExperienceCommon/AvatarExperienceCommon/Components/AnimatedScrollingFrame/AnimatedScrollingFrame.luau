-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceCommon").Parent.React)
local UseAXAnimateScrollFrameModule = require(script.Parent.useAXAnimateScrollFrame)

return ReactModule.forwardRef(function(Tbl, Callback)
	-- upvalues: ReactModule (copy), UseAXAnimateScrollFrameModule (copy)
	local UseRefResult = ReactModule.useRef(nil)
	UseAXAnimateScrollFrameModule(UseRefResult)
	local UseResult = ReactModule.useCallback(function(Current)
		-- upvalues: UseRefResult (copy), Callback (copy)
		UseRefResult.current = Current
		
		if typeof(Callback) == "table" then
			Callback.current = Current
			
			return
		end
		if typeof(Callback) == "function" then
			Callback(Current)
		end
	end, { Callback })
	local Copy = table.clone(Tbl)
	Copy.children = nil
	Copy.ref = UseResult
	
	return ReactModule.createElement("ScrollingFrame", Copy, Tbl.children)
end)