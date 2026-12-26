-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local function v0(_) end

if _G.__DEV__ then
	v0 = function(p1)
		if p1 == nil then
			error("invariant requires an error message argument")
		end
	end
end
return function(p1, Template: string, ...)
	-- upvalues: v0 (ref)
	v0(Template)
	
	if not p1 then
		if Template == nil then
			error("Minified exception occurred; use the non-minified dev environment for the full error message and additional helpful warnings.", 2)
			
			return
		end
		error(string.format(Template, ...), 2)
	end
end