-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.SystemTypes)
local UnpackContentModule = require(script.Parent.Parent.unpackContent)
local Module = {
	fromSystem = function(Text, IconName)
		return { system = { text = Text, iconName = IconName } }
	end
}

function Module.fromRichText(p1, IconName)
	-- upvalues: Module (copy)
	local FromSystemResult = Module.fromSystem(p1, IconName)
	FromSystemResult.system.richText = true
	
	return FromSystemResult
end

function Module.getDetail(p1)
	return p1.system
end

function Module.isSystemMessage(p1): boolean
	-- upvalues: UnpackContentModule (copy)
	local Content = p1.contents[1]
	
	return Content ~= nil and UnpackContentModule(Content) == "system"
end

return Module