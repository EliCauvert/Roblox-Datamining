-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local ParentModule = require(script.Parent)
local CommonMarkModule = require(Parent.CommonMark)
local _ = require(Markdown.Types)

return function(p1)
	-- upvalues: ParentModule (copy), CommonMarkModule (copy)
	local T = if p1 == nil or p1.extensions == nil then {} else p1.extensions
	local T1 = if p1 == nil or p1.parserOptions == nil then {} else table.clone(p1.parserOptions)
	local Tbl = T
	
	if T1.extensions ~= nil then
		Tbl = table.clone(T1.extensions)
		table.move(T, 1, #T, #Tbl + 1, Tbl)
		table.freeze(Tbl)
	end
	T1.extensions = Tbl
	table.freeze(T1)
	local BuildResult = ParentModule.build(Tbl)
	local Buffer = table.create(#Tbl)
	
	for _, Value in Tbl do
		local PrepareSource = Value.prepareSource
		
		if PrepareSource ~= nil then
			table.insert(Buffer, PrepareSource)
		end
	end
	local Data = {
		parseOptions = T1,
		parseDocument = function(p2, p3)
			-- upvalues: Buffer (copy), T1 (copy), CommonMarkModule (upval)
			local p4 = p3 or {}
			
			for _, Value in Buffer do
				p2 = Value(p2, p4, T1)
			end
			return CommonMarkModule.parse(p2, T1)
		end,
		toRendererAst = function(ParseDocumentResult, p5)
			-- upvalues: BuildResult (copy)
			return BuildResult.toRendererAst(ParseDocumentResult, p5)
		end
	}
	
	function Data.parse(p5, ParseOptions)
		-- upvalues: Data (copy)
		return (Data.toRendererAst(Data.parseDocument(p5, ParseOptions), ParseOptions))
	end
	
	function Data.safeParse(p5, p6)
		-- upvalues: Data (copy)
		if p6 == nil then
			return pcall(Data.parse, p5)
		else
			return pcall(Data.parse, p5, p6)
		end
	end
	
	return Data
end