local Parent = script:FindFirstAncestor("HostDev").Parent.Parent
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local ReadFlagByNameModule = require(Parent.PlatformFlags.readFlagByName)
local DefaultFlagsModule = require(script.Parent.Generated.defaultFlags)
local t = {}

for _, value in require(script.Parent.hostConstants) do
	t[value] = true
end
return function(Tbl)
	-- upvalues: PlatformFlagsModule (copy), DefaultFlagsModule (copy), t (copy), ReadFlagByNameModule (copy)
	if not PlatformFlagsModule.FFlagPlatformFlagsAllOnProbe then
		return Tbl
	end
	local Copy = table.clone(Tbl)
	
	for i in DefaultFlagsModule.rolloutDefaults() do
		if type(Copy[i]) == "boolean" and not t[i] then
			local Match: string? = string.match(i, "^FFlag(.+)$")
			
			if Match then
				local FlagByNameModule, FlagByNameModule2 = ReadFlagByNameModule(Match)
				
				if FlagByNameModule then
					FlagByNameModule = FlagByNameModule2 == true
				end
				Copy[i] = FlagByNameModule
			else
				Copy[i] = true
			end
		end
	end
	return Copy
end