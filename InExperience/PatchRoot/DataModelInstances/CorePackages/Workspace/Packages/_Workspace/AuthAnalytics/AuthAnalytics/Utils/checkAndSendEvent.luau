-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local DependenciesModule = require(Parent.dependencies)
local NewResult = DependenciesModule.Analytics.AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))
local Logging = DependenciesModule.Logging
local SharedFlagsModule = require(Parent.Parent.SharedFlags)
local EventStreamConstantsModule = require(Parent.Constants.EventStreamConstants)
local FFlagEnableAuthAnalyticsPrintDebuggingDev = SharedFlagsModule.FFlagEnableAuthAnalyticsPrintDebuggingDev

return function(Text1, Text2, List)
	-- upvalues: EventStreamConstantsModule (copy), Logging (copy), FFlagEnableAuthAnalyticsPrintDebuggingDev (copy), NewResult (copy)
	local T = {}
	List[EventStreamConstantsModule.EventTimingKeys.OsClock] = tostring(os.clock())
	List[EventStreamConstantsModule.EventTimingKeys.OsTime] = tostring(os.time())
	
	for i, Value in pairs(List) do
		if type(i) ~= "string" then
			Logging.warn("Failure logging " .. Text2 .. ": Expected " .. i .. " to be a string key but got " .. type(i))
			
			return
		end
		T[i] = Value
	end
	if FFlagEnableAuthAnalyticsPrintDebuggingDev then
		local Text = ""
		
		for i, Value in pairs(T) do
			Text ..= i .. ": " .. tostring(Value) .. ", "
		end
		print("Emitting EventIngest " .. Text2 .. ", context " .. Text1 .. " with args: " .. string.sub(Text, 1, -3))
	end
	NewResult:sendEventDeferred(Text1, Text2, T)
end