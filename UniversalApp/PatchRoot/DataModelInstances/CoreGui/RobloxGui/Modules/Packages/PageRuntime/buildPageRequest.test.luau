local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local BuildPageRequestModule = require(script.Parent.buildPageRequest)
DescribeFunction("buildPageRequest", function()
	-- upvalues: ItFunction (copy), BuildPageRequestModule (copy), ExpectFunction (copy), DescribeFunction (copy)
	ItFunction("SHOULD rotate the session once per first send and fill every declared source, the same for any page kind", function()
		-- upvalues: BuildPageRequestModule (upval), ExpectFunction (upval)
		local Count = 0
		local Text = "none"
		local config = {
			get = function()
				-- upvalues: Text (ref)
				return Text
			end,
			refresh = function(): string
				-- upvalues: Count (ref), Text (ref)
				Count += 1
				Text = `s{Count}`
				
				return Text
			end
		}
		local config1 = {
			requestFields = {
				sessionId = { session = true },
				surface = { owned = true },
				sortId = { routeParameter = "sortId" },
				limit = { literal = 5 },
				gated = {
					literal = "x",
					gate = function(): boolean
						return false
					end
				}
			},
			systemInfo = { deviceName = "deviceName" },
			session = {
				rotation = "perSend",
				getStore = function()
					-- upvalues: config (copy)
					return config
				end
			}
		}
		local config2 = {
			routeParameters = { sortId = "top" },
			flags = function()
				return {}
			end,
			systemInfo = function()
				return { deviceName = "phone", unused = "u" }
			end,
			ownedFields = function(_, p1)
				return if p1.item then nil else { surface = "party" }
			end,
			popPrefetchSessionId = function()
				return nil
			end
		}
		local PageRequestModule = BuildPageRequestModule(config1, config2, { cause = "mount", refresh = false, nextPage = false })
		ExpectFunction(PageRequestModule.sessionId).toBe("s1")
		ExpectFunction(PageRequestModule.fields).toEqual({
			sessionId = "s1",
			surface = "party",
			sortId = "top",
			limit = 5,
			deviceName = "phone"
		})
		local PageRequestModule1 = BuildPageRequestModule(config1, config2, { cause = "loadMore", refresh = false, nextPage = true })
		local PageRequestModule11 = BuildPageRequestModule(config1, config2, {
			cause = "item",
			refresh = false,
			nextPage = false,
			item = "k"
		})
		ExpectFunction(PageRequestModule1.sessionId).toBe("s1")
		ExpectFunction(PageRequestModule11.fields.sessionId).toBe("s1")
		ExpectFunction(PageRequestModule11.fields.surface).toBeNil()
		ExpectFunction(BuildPageRequestModule(config1, config2, { cause = "pull", refresh = false, nextPage = false }).sessionId).toBe("s2")
	end)
	DescribeFunction("declared sources", function()
		-- upvalues: BuildPageRequestModule (upval), ItFunction (upval), ExpectFunction (upval)
		local config = { audienceOn = false }
		local config1 = {
			selections = { device = "phone", country = "", audience = "all" }
		}
		local config2 = {
			requestFields = {
				page_type = { flag = "pageType" },
				device = {
					key = "device",
					scopeField = function(): string
						return "selections"
					end
				},
				country = {
					key = "country",
					scopeField = function(): string
						return "selections"
					end
				},
				audience = {
					key = "audience",
					scopeField = function(): string
						return "selections"
					end,
					gate = function()
						-- upvalues: config (copy)
						return config.audienceOn
					end
				},
				selected_genre = { owned = true }
			}
		}
		
		local function build(p1, p2)
			-- upvalues: config1 (copy), BuildPageRequestModule (upval), config2 (copy)
			return BuildPageRequestModule(config2, {
				routeParameters = {},
				flags = function()
					-- upvalues: p1 (copy)
					return p1
				end,
				systemInfo = function()
					return {}
				end,
				readScopeField = function(p3)
					-- upvalues: config1 (upval)
					return config1[p3]
				end,
				ownedFields = function()
					-- upvalues: p2 (copy)
					return p2
				end,
				popPrefetchSessionId = function()
					return nil
				end
			}, { cause = "mount", refresh = false, nextPage = false }).fields
		end
		
		ItFunction("SHOULD send each source's value and omit empty values and fields whose gate is off", function()
			-- upvalues: ExpectFunction (upval), build (copy), config (copy)
			ExpectFunction((build({ pageType = "" }, nil))).toEqual({ device = "phone" })
			config.audienceOn = true
			ExpectFunction((build({ pageType = "p" }, { selected_genre = "g" }))).toEqual({
				page_type = "p",
				device = "phone",
				audience = "all",
				selected_genre = "g"
			})
		end)
		ItFunction("SHOULD refuse an owned value for a key the page does not declare as owned", function()
			-- upvalues: ExpectFunction (upval), build (copy)
			ExpectFunction(function()
				-- upvalues: build (upval)
				build({}, { device = "tablet" })
			end).toThrow()
		end)
		ItFunction("SHOULD read the host flags only when a declared field names a flag", function()
			-- upvalues: BuildPageRequestModule (upval), ExpectFunction (upval), config2 (copy)
			local Count = 0
			local config = {
				routeParameters = { sortId = "top" },
				flags = function()
					-- upvalues: Count (ref)
					Count += 1
					
					return {}
				end,
				systemInfo = function()
					return {}
				end,
				popPrefetchSessionId = function()
					return nil
				end
			}
			BuildPageRequestModule({
				requestFields = { sortId = { routeParameter = "sortId" } }
			}, config, { cause = "mount", refresh = false, nextPage = false })
			ExpectFunction(Count).toBe(0)
			BuildPageRequestModule(config2, config, { cause = "mount", refresh = false, nextPage = false })
			ExpectFunction(Count).toBe(1)
		end)
	end)
end)