local Markdown = script:FindFirstAncestor("Markdown")
local ParentModule = require(script.Parent)
local CommonMarkModule = require(Markdown.Parent.CommonMark)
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
	
	for _, value in Tbl do
		local PrepareSource = value.prepareSource
		
		if PrepareSource ~= nil then
			table.insert(Buffer, PrepareSource)
		end
	end
	local config = {
		parseOptions = T1,
		parseDocument = function(p2, p3)
			-- upvalues: Buffer (copy), T1 (copy), CommonMarkModule (upval)
			local P2 = p3 or {}
			for _, value in Buffer do
				p2 = value(p2, P2, T1)
			end
			return CommonMarkModule.parse(p2, T1)
		end,
		toRendererAst = function(ParseDocumentResult, p4)
			-- upvalues: BuildResult (copy)
			return BuildResult.toRendererAst(ParseDocumentResult, p4)
		end
	}
	
	function config.parse(p4, ParseOptions)
		-- upvalues: config (copy)
		return (config.toRendererAst(config.parseDocument(p4, ParseOptions), ParseOptions))
	end
	
	function config.safeParse(p4, p5)
		-- upvalues: config (copy)
		return if p5 == nil then pcall(config.parse, p4) else pcall(config.parse, p4, p5)
	end
	
	return config
end