local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local PreviewTranslationsModule = require(script.Parent.PreviewTranslations)

local function _(p1)
	return p1
end

local _ = function(p1)
	return p1
end

local function translation(Namespace, Key, Map_key)
	return {
		kind = {
			type = "translation",
			value = { namespace = Namespace, key = Key, map_key = Map_key }
		}
	}
end

local function prop(p1, Value)
	return { kind = { type = p1, value = Value } }
end

DescribeFunction("PreviewTranslations", function()
	-- upvalues: ItFunction (copy), translation (copy), prop (copy), ExpectFunction (copy), PreviewTranslationsModule (copy)
	ItFunction("SHOULD map each TranslationRef through localization format", function()
		-- upvalues: translation (upval), prop (upval), ExpectFunction (upval), PreviewTranslationsModule (upval)
		ExpectFunction(PreviewTranslationsModule.build({
			tile = {
				props = {
					badge = prop("conditional", {
						options = {
							translation("Feature.Home", "Label.HappeningNow", "17c9b9a0"),
							(translation("Feature.VirtualEvents", "JoinEvent", "a9dc8506"))
						}
					})
				}
			}
		}, function(p1)
			return if p1 == "Feature.Home.Label.HappeningNow" then "Happening Now" else p1
		end)).toEqual({
			["17c9b9a0"] = "Happening Now",
			a9dc8506 = "Feature.VirtualEvents.JoinEvent"
		})
	end)
	ItFunction("SHOULD keep the namespace.key when format fails", function()
		-- upvalues: prop (upval), ExpectFunction (upval), PreviewTranslationsModule (upval)
		ExpectFunction(PreviewTranslationsModule.build({
			tile = {
				props = {
					label = prop("translation", {
						namespace = "Feature.VirtualEvents",
						key = "NotifyMe",
						map_key = "64e267cc"
					})
				}
			}
		}, function()
			error("missing")
		end)).toEqual({ ["64e267cc"] = "Feature.VirtualEvents.NotifyMe" })
	end)
end)