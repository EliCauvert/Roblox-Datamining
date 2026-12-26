-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ReactModule = require(script:FindFirstAncestor("SduiCoreSystem").Parent.React)
local Count = 0

local function getNextUidKey(): string
	-- upvalues: Count (ref)
	Count += 1
	
	return (tostring(Count))
end

return function()
	-- upvalues: ReactModule (copy), Count (ref)
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		Count += 1
		UseRefResult.current = tostring(Count)
	end
	return UseRefResult
end