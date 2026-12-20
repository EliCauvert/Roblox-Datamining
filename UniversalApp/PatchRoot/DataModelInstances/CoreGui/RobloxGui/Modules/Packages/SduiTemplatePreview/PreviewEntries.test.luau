local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local PreviewEntriesModule = require(script.Parent.PreviewEntries)
local PreviewPayloadModule = require(script.Parent.PreviewPayload)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(Identifier)
	return {
		pageEntry = { robloxComponent = "Page", identifier = Identifier }
	}
end

DescribeFunction("PreviewEntries identifiers", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), PreviewEntriesModule (copy), PreviewPayloadModule (copy)
	ItFunction("SHOULD read the preview's identifier for an entry with none or an empty one", function()
		-- upvalues: ExpectFunction (upval), PreviewEntriesModule (upval), PreviewPayloadModule (upval)
		ExpectFunction(PreviewEntriesModule.identifierOf({
			pageEntry = { robloxComponent = "Page", identifier = nil }
		})).toBe(PreviewPayloadModule.PREVIEW_IDENTIFIER)
		ExpectFunction(PreviewEntriesModule.identifierOf({
			pageEntry = { robloxComponent = "Page", identifier = "" }
		})).toBe(PreviewPayloadModule.PREVIEW_IDENTIFIER)
		ExpectFunction(PreviewEntriesModule.identifierOf({
			pageEntry = { robloxComponent = "Page", identifier = "own" }
		})).toBe("own")
	end)
	ItFunction("SHOULD write the preview's identifier on an entry with an empty one and keep its own", function()
		-- upvalues: PreviewEntriesModule (upval), ExpectFunction (upval), PreviewPayloadModule (upval)
		local WithIdentifierResult = PreviewEntriesModule.withIdentifier({
			{
				pageEntry = { robloxComponent = "Page", identifier = "" }
			}
		}, 1)
		local WithIdentifierResult1 = PreviewEntriesModule.withIdentifier({
			{
				pageEntry = { robloxComponent = "Page", identifier = "own" }
			}
		}, 1)
		ExpectFunction(PreviewEntriesModule.identifierOf(WithIdentifierResult[1])).toBe(PreviewPayloadModule.PREVIEW_IDENTIFIER)
		ExpectFunction(WithIdentifierResult[1].pageEntry.identifier).toBe(PreviewPayloadModule.PREVIEW_IDENTIFIER)
		ExpectFunction(WithIdentifierResult1[1].pageEntry.identifier).toBe("own")
	end)
end)