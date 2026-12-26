-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ReactGlobalsModule = require(script.Parent.Parent.ReactGlobals)
local DescribeError = require(script.Parent["ErrorHandling.roblox"]).describeError
local _ = ReactGlobalsModule.__DEV__

return function(p1, _, Callback: (any, any) -> (), p2, ...)
	-- upvalues: ReactGlobalsModule (copy), DescribeError (copy)
	local v1 = nil
	local Enabled = nil
	
	if ReactGlobalsModule.__YOLO__ then
		Enabled = true
		
		if p2 == nil then
			Callback(...)
		else
			Callback(p2, ...)
		end
	elseif p2 == nil then
		Enabled, v3 = xpcall(Callback, DescribeError, ...)
	else
		Enabled, v3 = xpcall(Callback, DescribeError, p2, ...)
	end
	if not Enabled then
		p1.onError(v1)
	end
end