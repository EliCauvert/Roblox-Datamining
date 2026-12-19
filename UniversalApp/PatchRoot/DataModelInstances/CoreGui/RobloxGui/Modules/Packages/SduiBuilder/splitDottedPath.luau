local SduiBuilderPathSplits = require(script:FindFirstAncestor("SduiBuilder").Parent.Host.HostScope).declare("SduiBuilder.pathSplits", function()
	return {}
end)

return function(Text: string)
	-- upvalues: SduiBuilderPathSplits (copy)
	local GetResult = SduiBuilderPathSplits.get()
	local GetResultEntry = GetResult[Text]
	
	if GetResultEntry == nil then
		local Parts = string.split(Text, ".")
		table.freeze(Parts)
		GetResult[Text] = Parts
		
		return Parts
	else
		return GetResultEntry
	end
end