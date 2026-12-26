-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local _ = require(Markdown.Adapter.AdapterTypes)
local CommonMarkModule = require(Parent.CommonMark)
local RulesModule = require(Markdown.Adapter.Rules)
local StreamingHeaderModule = require(script.Parent.StreamingHeader)
local TableKindModule = require(script.Parent.TableKind)

return {
	MAX_CELLS = 10000,
	create = function()
		-- upvalues: CommonMarkModule (copy), TableKindModule (copy), RulesModule (copy), StreamingHeaderModule (copy)
		local BuildResult = CommonMarkModule.Ext.Gfm.Tables.TablesExtension.builder():maxCells(10000):build()
		
		return table.freeze({
			extendParser = BuildResult.extendParser,
			extendHtmlRenderer = BuildResult.extendHtmlRenderer,
			extendAdapter = function(p1)
				-- upvalues: TableKindModule (upval), RulesModule (upval)
				p1:block(TableKindModule.TableBlock, RulesModule.tableBlock(10000))
			end,
			prepareSource = function(p1, p2, p3)
				-- upvalues: StreamingHeaderModule (upval)
				return if p2.isStreaming == true then StreamingHeaderModule.complete(p1, p3) else p1
			end
		})
	end
}