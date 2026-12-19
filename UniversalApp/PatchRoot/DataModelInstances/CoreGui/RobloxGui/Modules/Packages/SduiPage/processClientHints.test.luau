local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local GetClientHintsFunction = require(Parent.SduiBuilder.getClientHints).getClientHints
local ProcessClientHintsModule = require(Parent.SduiPage.processClientHints)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function hinted(...)
	return {
		kind = {
			value = { shared = { data = { client_hints = { ... } } } }
		}
	}
end

local function register(p1)
	-- upvalues: GetClientHintsFunction (copy)
	local List = {}
	GetClientHintsFunction().register(p1, {
		contentType = "universe",
		idKey = "universe_id",
		fetchMany = function(p2)
			-- upvalues: List (copy)
			table.insert(List, p2)
		end
	})
	
	return List
end

local function contextFor(p1, PageEntries, List)
	return {
		pageEntries = PageEntries,
		getTemplateForRobloxComponent = function(p2)
			-- upvalues: List (copy), p1 (copy)
			if List then
				table.insert(List, p2)
			end
			return p1[p2]
		end,
		getKnownTemplates = function()
			-- upvalues: p1 (copy)
			local List = {}
			
			for _, value in p1 do
				table.insert(List, value)
			end
			return List
		end
	}
end

DescribeFunction("processClientHints", function()
	-- upvalues: ItFunction (copy), Callback (copy), register (copy), hinted (copy), ProcessClientHintsModule (copy), contextFor (copy), ExpectFunction (copy)
	ItFunction("calls fetchMany once per tag with the deduped ids of the components that declare it", function()
		-- upvalues: Callback (upval), register (upval), hinted (upval), ProcessClientHintsModule (upval), contextFor (upval), ExpectFunction (upval)
		Callback()
		local PrewarmIcon = register("prewarm_icon")
		local PrewarmLargeIcon = register("prewarm_large_icon")
		ProcessClientHintsModule((contextFor({
			Feed = { kind = { value = {} } },
			SmallCarousel = hinted("prewarm_icon"),
			BothCarousel = hinted("prewarm_icon", "prewarm_large_icon"),
			WideRow = { kind = { value = {} } }
		}, {
			{
				robloxComponentType = "Feed",
				componentInputData = {
					rows = {
						{
							roblox_component = "SmallCarousel",
							items = {
								{ kind = { value = { universe_id = "1" } } },
								{ universe_id = 2 }
							}
						},
						{
							roblox_component = "WideRow",
							items = { { universe_id = "9" } }
						},
						{
							roblox_component = "BothCarousel",
							items = {
								{ universe_id = "2" },
								{ nested = { universe_id = "3" } }
							}
						}
					}
				}
			}
		})))
		ExpectFunction(PrewarmIcon).toEqual({ { "1", "2", "3" } })
		ExpectFunction(PrewarmLargeIcon).toEqual({ { "2", "3" } })
	end)
	ItFunction("ignores a tag nobody registered and a response whose templates declare none", function()
		-- upvalues: Callback (upval), register (upval), ProcessClientHintsModule (upval), contextFor (upval), hinted (upval), ExpectFunction (upval)
		Callback()
		local PrewarmIcon = register("prewarm_icon")
		ProcessClientHintsModule((contextFor({
			Unregistered = hinted("future_tag"),
			Plain = { kind = { value = {} } }
		}, {
			{
				robloxComponentType = "Unregistered",
				componentInputData = { universe_id = "1" }
			},
			{
				robloxComponentType = "Plain",
				componentInputData = { universe_id = "1" }
			}
		})))
		ExpectFunction(PrewarmIcon).toEqual({})
	end)
	ItFunction("skips a page entry that names no component", function()
		-- upvalues: Callback (upval), register (upval), ProcessClientHintsModule (upval), contextFor (upval), hinted (upval), ExpectFunction (upval)
		Callback()
		local PrewarmIcon = register("prewarm_icon")
		ProcessClientHintsModule((contextFor({ Inner = hinted("prewarm_icon") }, {
			{
				componentInputData = { roblox_component = "Inner", universe_id = "1" }
			}
		})))
		ExpectFunction(PrewarmIcon).toEqual({})
	end)
	ItFunction("scans a template once and reuses it for the next response", function()
		-- upvalues: Callback (upval), register (upval), hinted (upval), contextFor (upval), ProcessClientHintsModule (upval), ExpectFunction (upval)
		Callback()
		local PrewarmIcon = register("prewarm_icon")
		local t = {}
		local ContextForResult = contextFor({
			Page = {
				kind = { value = { child = { roblox_component = "Inner" } } }
			},
			Inner = hinted("prewarm_icon")
		}, {
			{
				robloxComponentType = "Page",
				componentInputData = { universe_id = "7" }
			}
		}, t)
		ProcessClientHintsModule(ContextForResult)
		local CountT = #t
		ProcessClientHintsModule(ContextForResult)
		ExpectFunction(PrewarmIcon).toEqual({ { "7" }, { "7" } })
		ExpectFunction(CountT).toBe(2)
		ExpectFunction(#t - CountT).toBe(1)
	end)
end)