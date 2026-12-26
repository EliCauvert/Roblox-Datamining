-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local EscapeRichTextModule = require(script:FindFirstAncestor("ChatUIPrimitives").Utils.escapeRichText)

return function(p1, List): string
	-- upvalues: EscapeRichTextModule (copy)
	local List1 = { "family" }
	local Config = {
		family = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
	}
	
	if List ~= nil then
		for i, Value in List do
			if i ~= "family" then
				if Config[i] == nil then
					table.insert(List1, i)
				end
				Config[i] = Value
			end
		end
	end
	table.sort(List1)
	local Buffer = table.create(#List1)
	
	for i, Value in List1 do
		Buffer[i] = `{EscapeRichTextModule(Value)}='{EscapeRichTextModule(Config[Value])}'`
	end
	return `<font {table.concat(Buffer, " ")}>{EscapeRichTextModule(p1)}</font>`
end