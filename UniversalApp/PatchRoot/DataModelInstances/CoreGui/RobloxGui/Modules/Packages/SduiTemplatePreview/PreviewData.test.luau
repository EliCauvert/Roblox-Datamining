local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PreviewDataModule = require(script.Parent.PreviewData)

local function _(MapKey, Key, IdKind, IdValue)
	return {
		alias = "",
		mapKey = MapKey,
		key = Key,
		idKind = IdKind,
		idValue = IdValue
	}
end

DescribeFunction("PreviewData", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), PreviewDataModule (copy)
	ItFunction("SHOULD leave paths read through hydration keys out of the needed input paths", function()
		-- upvalues: ExpectFunction (upval), PreviewDataModule (upval)
		ExpectFunction(PreviewDataModule.neededInputPaths({ "ageRecommendation.summary", "b.name", "title" }, {
			{
				mapKey = "age_recommendation",
				key = "ageRecommendation",
				idKind = "inputPath",
				idValue = "universe_id",
				alias = ""
			},
			{
				mapKey = "badge",
				key = "b",
				idKind = "literal",
				idValue = "7",
				alias = ""
			},
			{
				mapKey = "creator",
				key = "creator",
				idKind = "default",
				idValue = "creator_key",
				alias = ""
			}
		})).toEqual({ "universe_id", "creator_key", "title" })
	end)
	ItFunction("SHOULD resolve root reads against the input and report other templates' reads per item", function()
		-- upvalues: PreviewDataModule (upval), ExpectFunction (upval)
		local List = {}
		
		for _, value in PreviewDataModule.hydrationReads({
			hydrationData = {
				badge = { ["7"] = {} },
				universe = { ["1"] = {}, ["2"] = {} }
			},
			inputData = { staticContent = { badgeId = "8", creatorKey = "c1" } },
			root = {
				templateId = "root",
				specs = {
					{
						mapKey = "badge",
						key = "badge",
						idKind = "literal",
						idValue = "7",
						alias = ""
					},
					{
						mapKey = "badge",
						key = "badge",
						idKind = "inputPath",
						idValue = "badge_id",
						alias = ""
					},
					{
						mapKey = "creator",
						key = "creator",
						idKind = "default",
						idValue = "creator_key",
						alias = ""
					},
					{
						mapKey = "song",
						key = "song",
						idKind = "default",
						idValue = "",
						alias = ""
					}
				}
			},
			others = {
				{
					templateId = "tile",
					specs = {
						{
							mapKey = "universe",
							key = "universe",
							idKind = "inputPath",
							idValue = "universe_id",
							alias = ""
						}
					}
				}
			}
		}) do
			table.insert(List, `{value.readBy} {value.mapKey}[{value.id or "-"}] {value.status} {value.entityCount}`)
		end
		ExpectFunction(List).toEqual({
			"root badge[7] present 1",
			"root badge[8] missing 1",
			"root creator[c1] missing 0",
			"root song[-] noId 0",
			"tile universe[-] perItem 2"
		})
	end)
end)