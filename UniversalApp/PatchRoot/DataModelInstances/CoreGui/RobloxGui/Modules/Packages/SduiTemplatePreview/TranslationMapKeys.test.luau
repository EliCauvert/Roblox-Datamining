local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TranslationMapKeysModule = require(script.Parent.TranslationMapKeys)

local function _(p1)
	return p1
end

local _ = function(p1)
	return p1
end

local function at(FillResult, ...)
	local FillResult1 = FillResult
	
	for _, value in { ... } do
		if typeof(FillResult1) ~= "table" then
			return nil
		end
		FillResult1 = FillResult1[value]
	end
	return FillResult1
end

DescribeFunction("TranslationMapKeys", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), TranslationMapKeysModule (copy), at (copy)
	ItFunction("SHOULD compute the same map_key as Template Management", function()
		-- upvalues: ExpectFunction (upval), TranslationMapKeysModule (upval)
		ExpectFunction(TranslationMapKeysModule.computeMapKey("Feature.Home", "Label.HappeningNow")).toBe("17c9b9a0")
		ExpectFunction(TranslationMapKeysModule.computeMapKey("Feature.VirtualEvents", "JoinEvent")).toBe("a9dc8506")
		ExpectFunction(TranslationMapKeysModule.computeMapKey("Feature.GameDetails", "Action.InviteFriends")).toBe("b3b4b594")
	end)
	ItFunction("SHOULD add a mapKey to every TranslationRef missing one, at any depth", function()
		-- upvalues: TranslationMapKeysModule (upval), ExpectFunction (upval), at (upval)
		local FillResult = TranslationMapKeysModule.fill({
			badge = {
				props = {
					text = {
						conditional = {
							options = {
								{
									translation = { namespace = "Feature.Home", key = "Label.HappeningNow" }
								},
								{ bindingPath = "event.formattedStartDate" }
							}
						}
					}
				}
			}
		})
		ExpectFunction(at(FillResult, "badge", "props", "text", "conditional", "options", 1, "translation", "mapKey")).toBe("17c9b9a0")
		ExpectFunction(at(FillResult, "badge", "props", "text", "conditional", "options", 2)).toEqual({ bindingPath = "event.formattedStartDate" })
	end)
	ItFunction("SHOULD keep a correct map key and leave the input unmodified", function()
		-- upvalues: TranslationMapKeysModule (upval), ExpectFunction (upval), at (upval)
		local config = {
			namespace = "Feature.Home",
			key = "Label.HappeningNow",
			map_key = "17c9b9a0"
		}
		local config1 = { namespace = "Feature.VirtualEvents", key = "JoinEvent" }
		local FillResult = TranslationMapKeysModule.fill({ a = config, b = config1 })
		ExpectFunction(at(FillResult, "a")).toBe(config)
		ExpectFunction(at(FillResult, "b", "mapKey")).toBe("a9dc8506")
		ExpectFunction(config1.mapKey).toBeNil()
	end)
	ItFunction("SHOULD recompute a map key left stale by an edited namespace or key", function()
		-- upvalues: TranslationMapKeysModule (upval), ExpectFunction (upval), at (upval)
		local Ref = {
			namespace = "Feature.VirtualEvents",
			key = "JoinEvent",
			map_key = "17c9b9a0"
		}
		local FillResult = TranslationMapKeysModule.fill({ ref = Ref })
		ExpectFunction(at(FillResult, "ref", "mapKey")).toBe("a9dc8506")
		ExpectFunction(at(FillResult, "ref", "map_key")).toBeNil()
		ExpectFunction(Ref.map_key).toBe("17c9b9a0")
	end)
	ItFunction("SHOULD return Hub JSON with no TranslationRefs unchanged", function()
		-- upvalues: ExpectFunction (upval), TranslationMapKeysModule (upval)
		local config = { text = { props = { text = { literal = "Hi" } } } }
		ExpectFunction(TranslationMapKeysModule.fill(config)).toBe(config)
	end)
end)