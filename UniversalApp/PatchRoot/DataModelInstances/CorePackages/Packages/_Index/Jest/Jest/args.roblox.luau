local Success, Result = pcall(function()
	return game:GetService("ProcessService")
end)
local t = {}

if Success then
	for _, commandLineArg in Result:GetCommandLineArgs() do
		local v1 = commandLineArg:split("=")
		v1[1] = v1[1]:gsub("^%-%-", "")
		t[v1[1]] = v1[2] or true
	end
end
return t