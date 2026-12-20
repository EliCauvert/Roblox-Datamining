local config = {
	["en-us"] = function()
		return require(script.Parent.Strings.RobloxCoreScriptsPagesStringsEnUs)
	end
}

return {
	load = function(p1)
		-- upvalues: config (copy)
		local Entry = config[p1]
		
		return if Entry == nil then nil else Entry()
	end
}