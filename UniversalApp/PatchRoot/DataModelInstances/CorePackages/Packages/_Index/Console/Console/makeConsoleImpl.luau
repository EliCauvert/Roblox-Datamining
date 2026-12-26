-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local InspectFunction = require(script.Parent.Parent.Collections).inspect

return function()
	-- upvalues: InspectFunction (copy)
	local Count = 0
	
	local function indent(): string
		-- upvalues: Count (ref)
		return string.rep("  ", Count)
	end
	
	return {
		log = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			print(string.rep("  ", Count) .. Formatted)
		end,
		debug = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			print(string.rep("  ", Count) .. Formatted)
		end,
		info = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			print(string.rep("  ", Count) .. Formatted)
		end,
		warn = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			warn(string.rep("  ", Count) .. Formatted)
		end,
		error = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			warn(string.rep("  ", Count) .. Formatted)
		end,
		group = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			print(string.rep("  ", Count) .. Formatted)
			Count += 1
		end,
		groupCollapsed = function(Template: string, ...)
			-- upvalues: InspectFunction (upval), Count (ref)
			local Formatted = if typeof(Template) == "string" then string.format(Template, ...) else InspectFunction(Template)
			print(string.rep("  ", Count) .. Formatted)
			Count += 1
		end,
		groupEnd = function()
			-- upvalues: Count (ref)
			if Count > 0 then
				Count -= 1
			end
		end
	}
end