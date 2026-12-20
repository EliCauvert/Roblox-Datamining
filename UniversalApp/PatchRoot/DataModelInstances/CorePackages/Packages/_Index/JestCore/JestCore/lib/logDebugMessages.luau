local Parent = script.Parent.Parent.Parent
local _ = require(Parent.LuauPolyfill)
local _ = require(Parent.JestTypes)
local JSON = require(Parent.RobloxShared).nodeUtils.JSON

return {
	default = function(GlobalConfig, Configs, p1)
		-- upvalues: JSON (copy)
		p1:write(JSON.stringify({
			version = "27.4.7",
			configs = Configs,
			globalConfig = GlobalConfig
		}, nil, "  ") .. "\n")
	end
}