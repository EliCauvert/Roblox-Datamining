local LuauPolyfillModule = require(script.Parent.Parent.Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local Callback = nil
local _ = require(script.Parent.Parent.Parent.Types)
local DefaultFunction = require(script.Parent.escapeHTML).default
local config = {
	comment = { close = "", open = "" },
	content = { close = "", open = "" },
	prop = { close = "", open = "" },
	tag = { close = "", open = "" },
	value = { close = "", open = "" }
}

local function printChildren(p1, p2, p3, p4, p5, Callback1)
	-- upvalues: Array (copy), Callback (ref)
	return Array.join(Array.map(p1, function(p6): string
		-- upvalues: p2 (copy), p3 (copy), Callback (upval), Callback1 (copy), p4 (copy), p5 (copy)
		return p2.spacingOuter .. p3 .. (if typeof(p6) == "string" then Callback(p6, p2) else Callback1(p6, p2, p3, p4, p5))
	end), "")
end

Callback = function(p1, p2): string
	-- upvalues: config (copy), DefaultFunction (copy)
	local Content = (p2.colors or config).content
	
	return Content.open .. DefaultFunction(p1) .. Content.close
end

return {
	printProps = function(p1, p2, p3, Text, p4, p5, Callback)
		-- upvalues: config (copy), Array (copy)
		local Text1 = Text .. p3.indent
		local Colors = p3.colors or config
		
		return Array.join(Array.map(p1, function(p6): string
			-- upvalues: p2 (copy), Callback (copy), p3 (copy), Text1 (copy), p4 (copy), p5 (copy), Text (copy), Colors (copy)
			local v1 = p2[p6]
			local CallbackResult = Callback(v1, p3, Text1, p4, p5)
			
			if typeof(v1) ~= "string" then
				if string.find(CallbackResult, "\n") ~= nil then
					CallbackResult = p3.spacingOuter .. Text1 .. CallbackResult .. p3.spacingOuter .. Text
				end
				CallbackResult = "{" .. CallbackResult .. "}"
			end
			return p3.spacingInner .. Text .. Colors.prop.open .. Colors.prop.open .. (if typeof(p6) == "table" then if p6.name then p6.name else Callback(p6, p3, Text1, p4, p5) else p6) .. Colors.prop.close .. "=" .. Colors.value.open .. CallbackResult .. Colors.value.close .. Colors.value.close
		end), "")
	end,
	printChildren = printChildren,
	printText = Callback,
	printComment = function(p1, p2): string
		-- upvalues: config (copy), DefaultFunction (copy)
		local Comment = (p2.colors or config).comment
		
		return Comment.open .. "<!--" .. DefaultFunction(p1) .. "-->" .. Comment.close
	end,
	printElement = function(Text, Text1, Text2, p1, Text3): string
		-- upvalues: config (copy), Boolean (copy)
		local Tag = (p1.colors or config).tag
		
		return Tag.open .. "<" .. Text .. (if Boolean.toJSBoolean(Text1) then Tag.close .. Text1 .. p1.spacingOuter .. Text3 .. Tag.open else Text1) .. (if Boolean.toJSBoolean(Text2) then ">" .. Tag.close .. Text2 .. p1.spacingOuter .. Text3 .. Tag.open .. "</" .. Text else (if Boolean.toJSBoolean(Text1) and not Boolean.toJSBoolean(p1.min) then "" else " ") .. "/") .. ">" .. Tag.close
	end,
	printElementAsLeaf = function(Text, p1): string
		-- upvalues: config (copy)
		local Tag = (p1.colors or config).tag
		
		return Tag.open .. "<" .. Text .. Tag.close .. " …" .. Tag.open .. " />" .. Tag.close
	end
}