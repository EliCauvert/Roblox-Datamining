local Parent = script.Parent.Parent
local RobloxSharedModule = require(Parent.RobloxShared)
local _ = require(Parent.LuauPolyfill)

return {
	equals = RobloxSharedModule.expect.equals,
	isA = RobloxSharedModule.expect.isA,
	fnNameFor = function(_): string
		return "[Function]"
	end,
	isUndefined = function(p1): boolean
		return p1 == nil
	end,
	getPrototype = function(p1)
		return if getmetatable(p1) == nil then nil else getmetatable(p1).__index
	end,
	hasProperty = function(p1, p2): boolean?
		if not p1 then
			return false
		end
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy), p2 (copy)
			return p1[p2]
		end)
		
		if Success then
			return Result ~= nil
		else
			error(Result)
		end
	end
}