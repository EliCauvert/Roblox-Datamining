-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local HttpService = game:GetService("HttpService")

return function(Text)
	-- upvalues: HttpService (copy)
	local Success, Result = pcall(function()
		-- upvalues: HttpService (upval), Text (copy)
		return HttpService:JSONDecode(Text)
	end)
	
	if Success then
		return Result
	elseif _G.__TEST_SUITE_PACKAGE__ or _G.__TESTEZ_RUNNING_TEST__ then
		return nil
	else
		warn(debug.traceback("Failed to decode JSON: " .. Text))
		
		return nil
	end
end