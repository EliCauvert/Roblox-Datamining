-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(Markdown.Types)
local EmphasisParserModule = require(script.Parent.EmphasisParser)
local Flags = require(Markdown.Parent.MarkdownCore).Flags

return ({
	postProcessTokens = function(p1)
		-- upvalues: Flags (copy), EmphasisParserModule (copy)
		local List = {}
		local A = 1
		local IsTableRow = false
		
		for i = 1, #p1 do
			local v1 = p1[i]
			local IsTableDivider: boolean = IsTableRow and v1.name == "TABLE_DIVIDER"
			
			if Flags.FFlagMarkdownTables and v1.isBlock then
				IsTableRow = v1.name == "TABLE_ROW"
			end
			if v1.isBlock or v1.name == "LINE_BREAK" or IsTableDivider then
				if A < i then
					for _, Value in EmphasisParserModule.processEmphasisRun(p1, A, i - 1) do
						table.insert(List, Value)
					end
				end
				table.insert(List, v1)
				A = i + 1
			end
		end
		if A <= #p1 then
			for _, Value1 in EmphasisParserModule.processEmphasisRun(p1, A, #p1) do
				table.insert(List, Value1)
			end
		end
		return List
	end
}).postProcessTokens