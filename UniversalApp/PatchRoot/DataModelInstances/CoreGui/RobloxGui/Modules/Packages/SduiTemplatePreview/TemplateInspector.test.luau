local JestGlobalsModule = require(script:FindFirstAncestor("SduiTemplatePreview").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TemplateInspectorModule = require(script.Parent.TemplateInspector)

local function _(p1)
	return p1
end

local _ = function(p1)
	return p1
end

local function prop(p1, Value, FullName)
	return {
		kind = { type = p1, value = Value },
		descriptor = if FullName then { name = FullName, fullName = FullName } else nil
	}
end

local _ = function(Tbl)
	local Copy = table.clone(Tbl)
	table.sort(Copy)
	
	return Copy
end

local function defaultIdPathOf(p1)
	return if p1 == "ageRecommendation" then { "universe_id" } else nil
end

DescribeFunction("TemplateInspector", function()
	-- upvalues: ItFunction (copy), TemplateInspectorModule (copy), prop (copy), ExpectFunction (copy), defaultIdPathOf (copy)
	ItFunction("SHOULD collect bindings from every prop source, skipping literals, tokens, and client sources", function()
		-- upvalues: TemplateInspectorModule (upval), prop (upval), ExpectFunction (upval)
		local InspectResult = TemplateInspectorModule.inspect({
			props = {
				label = prop("literal", "Hello", "StringProp"),
				tag = {
					descriptor = nil,
					kind = { type = "token", value = "text-body-medium" }
				},
				title = {
					descriptor = nil,
					kind = { type = "binding_path", value = "title" }
				},
				width = {
					descriptor = nil,
					kind = { type = "binding_path", value = "responsive.width" }
				},
				gated = {
					descriptor = nil,
					kind = { type = "binding_path", value = "capability.voice" }
				},
				policy = {
					descriptor = nil,
					kind = {
						type = "binding_path",
						value = "policy.isSubjectToChinaPolicies"
					}
				},
				count = {
					descriptor = nil,
					kind = {
						type = "format",
						value = {
							args = {
								{ kind = { type = "binding_path", value = "count" } },
								{ kind = { type = "literal", value = "2" } }
							}
						}
					}
				},
				state = {
					descriptor = nil,
					kind = {
						type = "conditional",
						value = {
							options = {
								{
									condition = { field = "isOn", boolValue = true },
									kind = { type = "literal", value = "on" }
								}
							}
						}
					}
				}
			}
		})
		local Copy = table.clone(InspectResult.bindingPaths)
		table.sort(Copy)
		ExpectFunction(Copy).toEqual({ "count", "isOn", "title" })
		ExpectFunction(InspectResult.nestedRobloxComponents).toEqual({})
	end)
	ItFunction("SHOULD collect nested RCTs from lists, deprecated item_list, and nested literals", function()
		-- upvalues: TemplateInspectorModule (upval), ExpectFunction (upval)
		local InspectResult = TemplateInspectorModule.inspect({
			props = {
				items = {
					kind = {
						type = "component_list",
						value = {
							source = { type = "binding_path", value = "feed.items" },
							default_item = { roblox_component = "Tile" }
						}
					},
					descriptor = {
						name = "LazyNestedComponentListProp",
						fullName = "LazyNestedComponentListProp"
					}
				},
				legacy = {
					kind = {
						type = "item_list",
						value = {
							items = {
								{
									binding_path = "badges",
									roblox_component = "BadgesSeeAllGrid"
								}
							}
						}
					},
					descriptor = {
						name = "LazyNestedComponentListProp",
						fullName = "LazyNestedComponentListProp"
					}
				},
				child = {
					kind = {
						type = "literal",
						value = { roblox_component = "GameItemsHeader" }
					},
					descriptor = {
						name = "NestedComponentProp",
						fullName = "NestedComponentProp"
					}
				}
			}
		})
		local Copy = table.clone(InspectResult.bindingPaths)
		table.sort(Copy)
		ExpectFunction(Copy).toEqual({ "badges", "feed.items" })
		local Copy1 = table.clone(InspectResult.nestedRobloxComponents)
		table.sort(Copy1)
		ExpectFunction(Copy1).toEqual({ "BadgesSeeAllGrid", "GameItemsHeader", "Tile" })
	end)
	ItFunction("SHOULD keep paths read from list entries out of the page-scope paths", function()
		-- upvalues: TemplateInspectorModule (upval), ExpectFunction (upval)
		local function inline(Value)
			return {
				kind = {
					type = "text",
					value = {
						props = {
							text = {
								descriptor = nil,
								kind = { type = "binding_path", value = Value }
							}
						}
					}
				}
			}
		end
		
		local InspectResult = TemplateInspectorModule.inspect({
			props = {
				rows = {
					kind = {
						type = "component_list",
						value = {
							source = { type = "binding_path", value = "rows" },
							default_item = { inline_component = inline("row_title") }
						}
					},
					descriptor = {
						name = "LazyNestedComponentListProp",
						fullName = "LazyNestedComponentListProp"
					}
				},
				legacy = {
					kind = {
						type = "item_list",
						value = {
							items = { { inline_component = inline("legacy_title") } }
						}
					},
					descriptor = {
						name = "LazyNestedComponentListProp",
						fullName = "LazyNestedComponentListProp"
					}
				},
				header = {
					kind = {
						type = "literal",
						value = { inline_component = inline("header_title") }
					},
					descriptor = {
						name = "NestedComponentProp",
						fullName = "NestedComponentProp"
					}
				}
			}
		})
		local Copy = table.clone(InspectResult.bindingPaths)
		table.sort(Copy)
		ExpectFunction(Copy).toEqual({ "header_title", "legacy_title", "rows" })
		ExpectFunction(InspectResult.itemBindingPaths).toEqual({ "row_title" })
	end)
	ItFunction("SHOULD derive hydration map keys and binding keys from content types", function()
		-- upvalues: ExpectFunction (upval), TemplateInspectorModule (upval), defaultIdPathOf (upval)
		ExpectFunction(TemplateInspectorModule.hydrationSpecsFromSchema({
			view = {
				props = {},
				shared = {
					data = {
						{
							contentType = "HYDRATION_CONTENT_TYPE_BADGE",
							idBinding = { inputPath = "badge_id" }
						},
						{
							content_type = "HYDRATION_CONTENT_TYPE_MARKETPLACE_CATALOG_SORT",
							id_binding = { literal = "7" }
						},
						{
							contentType = "HYDRATION_CONTENT_TYPE_AGE_RECOMMENDATION",
							alias = "age"
						},
						{
							contentType = "HYDRATION_CONTENT_TYPE_INVALID",
							idBinding = { literal = "1" }
						}
					}
				}
			}
		}, defaultIdPathOf)).toEqual({
			{
				mapKey = "badge",
				key = "badge",
				idKind = "inputPath",
				idValue = "badge_id",
				alias = ""
			},
			{
				mapKey = "catalog_sort",
				key = "marketplaceCatalogSort",
				idKind = "literal",
				idValue = "7",
				alias = ""
			},
			{
				mapKey = "age_recommendation",
				key = "age",
				idKind = "default",
				idValue = "universe_id",
				alias = "age"
			}
		})
	end)
	ItFunction("SHOULD tolerate nil and empty templates", function()
		-- upvalues: ExpectFunction (upval), TemplateInspectorModule (upval)
		ExpectFunction(TemplateInspectorModule.inspect(nil).bindingPaths).toEqual({})
		ExpectFunction(TemplateInspectorModule.inspect({}).bindingPaths).toEqual({})
		ExpectFunction(TemplateInspectorModule.inspect(nil).translationRefs).toEqual({})
	end)
	ItFunction("SHOULD collect TranslationRefs from props and format strings, in both conditional branches", function()
		-- upvalues: TemplateInspectorModule (upval), ExpectFunction (upval)
		local t = {}
		
		for _, translationRef in TemplateInspectorModule.inspect({
			props = {
				label = {
					descriptor = nil,
					kind = {
						type = "translation",
						value = {
							namespace = "Feature.VirtualEvents",
							key = "JoinEvent",
							map_key = "a9dc8506"
						}
					}
				},
				caption = {
					descriptor = nil,
					kind = {
						type = "format",
						value = {
							translation = {
								namespace = "Feature.Home",
								key = "Label.HappeningNow",
								mapKey = "17c9b9a0"
							},
							args = {}
						}
					}
				},
				state = {
					descriptor = nil,
					kind = {
						type = "conditional",
						value = {
							options = {
								{
									kind = {
										type = "translation",
										value = {
											namespace = "Feature.VirtualEvents",
											key = "NotifyMe",
											map_key = "64e267cc"
										}
									}
								},
								{
									kind = {
										type = "translation",
										value = {
											namespace = "Feature.VirtualEvents",
											key = "UnfollowEvent",
											map_key = "de12050b"
										}
									}
								}
							}
						}
					}
				}
			}
		}).translationRefs do
			t[translationRef.mapKey] = translationRef
		end
		ExpectFunction(t).toEqual({
			a9dc8506 = {
				namespace = "Feature.VirtualEvents",
				key = "JoinEvent",
				mapKey = "a9dc8506"
			},
			["17c9b9a0"] = {
				namespace = "Feature.Home",
				key = "Label.HappeningNow",
				mapKey = "17c9b9a0"
			},
			["64e267cc"] = {
				namespace = "Feature.VirtualEvents",
				key = "NotifyMe",
				mapKey = "64e267cc"
			},
			de12050b = {
				namespace = "Feature.VirtualEvents",
				key = "UnfollowEvent",
				mapKey = "de12050b"
			}
		})
	end)
end)