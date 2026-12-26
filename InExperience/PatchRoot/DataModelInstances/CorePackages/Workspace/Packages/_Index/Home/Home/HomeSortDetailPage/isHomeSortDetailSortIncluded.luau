-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local FFlagLuaAppSduiHomePageSupport = require(script:FindFirstAncestor("Home").Parent.SharedFlags).FFlagLuaAppSduiHomePageSupport
local SduiHomeSortDetailExcludedTopicIds: string = game:DefineFastString("SduiHomeSortDetailExcludedTopicIds", "100000000, 300000000, 600000000, 100000010")
local SduiHomeSortDetailSupportedInputDataTypes: string = game:DefineFastString("SduiHomeSortDetailSupportedInputDataTypes", "experience_carousel")
local T = {}
local T1 = {}

if FFlagLuaAppSduiHomePageSupport then
	for i in SduiHomeSortDetailExcludedTopicIds:gmatch("([^,%s]+)") do
		T[i] = true
	end
	for i1 in SduiHomeSortDetailSupportedInputDataTypes:gmatch("([^,%s]+)") do
		T1[i1] = true
	end
end
return function(p1, p2): boolean
	-- upvalues: T (copy), T1 (copy)
	return p1 ~= nil and (p2 ~= nil and (T[tostring(p1)] ~= true and T1[tostring(p2)] == true))
end