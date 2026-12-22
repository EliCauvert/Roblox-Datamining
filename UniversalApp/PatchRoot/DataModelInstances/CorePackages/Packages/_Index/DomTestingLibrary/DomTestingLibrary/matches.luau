local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Error1 = LuauPolyfillModule.Error
local String = LuauPolyfillModule.String
local InstanceofFunction = LuauPolyfillModule.instanceof
local LuauRegExpModule = require(Parent.LuauRegExp)
local Callback = nil
local _ = require(script.Parent.types)

local function _(p1): boolean
	-- upvalues: Error1 (copy)
	if p1 == nil then
		error(Error1.new(("It looks like %s was passed instead of a matcher. Did you do something like getByText(%s)?"):format(tostring(p1), (tostring(p1)))))
	end
	return true
end

local function fuzzyMatches(p1, p2, Callback2, Callback1)
	-- upvalues: Error1 (copy), Callback (ref)
	if typeof(p1) ~= "string" then
		return false
	end
	if Callback2 == nil then
		error(Error1.new(("It looks like %s was passed instead of a matcher. Did you do something like getByText(%s)?"):format(tostring(Callback2), (tostring(Callback2)))))
	end
	local CallbackResult: string = Callback1(p1)
	
	return if typeof(Callback2) == "string" or typeof(Callback2) == "number" then CallbackResult:lower():find(tostring(Callback2):lower()) ~= nil elseif typeof(Callback2) == "function" then Callback2(CallbackResult, p2) else Callback(Callback2, CallbackResult)
end

local function matches(p1, p2, Callback2, Callback1)
	-- upvalues: Error1 (copy), InstanceofFunction (copy), LuauRegExpModule (copy), Callback (ref)
	if typeof(p1) ~= "string" then
		return false
	end
	if Callback2 == nil then
		error(Error1.new(("It looks like %s was passed instead of a matcher. Did you do something like getByText(%s)?"):format(tostring(Callback2), (tostring(Callback2)))))
	end
	local CallbackResult = Callback1(p1)
	
	return if typeof(Callback2) == "function" then Callback2(CallbackResult, p2) elseif InstanceofFunction(Callback2, LuauRegExpModule) then Callback(Callback2, CallbackResult) else CallbackResult == tostring(Callback2)
end

local function getDefaultNormalizer(p1)
	-- upvalues: String (copy)
	local T = if p1 == nil then {} else p1
	local NoTrim = T.trim == nil or T.trim
	local NoCollapseWhitespace = T.collapseWhitespace == nil or T.collapseWhitespace
	
	return function(p2)
		-- upvalues: NoTrim (copy), String (upval), NoCollapseWhitespace (copy)
		local Text = p2
		
		if NoTrim then
			Text = String.trim(Text)
		end
		if NoCollapseWhitespace then
			Text = Text:gsub("%s+", " ")
			
			return Text
		else
			return Text
		end
	end
end

Callback = function(p1, p2)
	return (p1:test(p2))
end

return {
	fuzzyMatches = fuzzyMatches,
	matches = matches,
	getDefaultNormalizer = getDefaultNormalizer,
	makeNormalizer = function(p1)
		-- upvalues: getDefaultNormalizer (copy), Error1 (copy)
		local Trim = p1.trim
		local CollapseWhitespace = p1.collapseWhitespace
		local Normalizer = p1.normalizer
		
		if not Normalizer then
			return (getDefaultNormalizer({ trim = Trim, collapseWhitespace = CollapseWhitespace }))
		end
		if Trim ~= nil or CollapseWhitespace ~= nil then
			error(Error1.new("trim and collapseWhitespace are not supported with a normalizer. If you want to use the default trim and collapseWhitespace logic in your normalizer, use \"getDefaultNormalizer({trim, collapseWhitespace})\" and compose that into your normalizer"))
		end
		return Normalizer
	end
}