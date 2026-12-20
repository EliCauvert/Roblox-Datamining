local RobloxAppHost = script:FindFirstAncestor("RobloxAppHost")
local Parent = RobloxAppHost.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HttpService = game:GetService("HttpService")
local EncodeProtoFixtureModule = require(RobloxAppHost.encodeProtoFixture)
local PageFixturesModule = require(RobloxAppHost.pageFixtures)
local ServiceContractsProtoModule = require(Parent.ServiceContractsProto)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
local SduiProtobufResponseHelpers = require(Parent.SduiBuilder.lazySduiModules).getSduiProtobufResponseHelpers()
local ParsePageEntriesFromResponse = SduiProtobufResponseHelpers.parsePageEntriesFromResponse
AfterEachFunction(function()
	-- upvalues: SduiProtobufResponseHelpers (copy), ParsePageEntriesFromResponse (copy)
	SduiProtobufResponseHelpers.parsePageEntriesFromResponse = ParsePageEntriesFromResponse
end)
DescribeFunction("RobloxAppHost.pageFixtures", function()
	-- upvalues: ItFunction (copy), PageFixturesModule (copy), ExpectFunction (copy), Parent (copy), HttpService (copy), EncodeProtoFixtureModule (copy), Callback (copy), ServiceContractsProtoModule (copy), SduiProtobufResponseHelpers (copy)
	ItFunction("serves response.json at the page's request path, and nothing without one", function()
		-- upvalues: PageFixturesModule (upval), ExpectFunction (upval)
		local PageFixturesModuleResult = PageFixturesModule({
			WithResponse = {
				fixtures = {
					path = "/with/v1",
					load = function()
						return { response = "{}", other = "x" }
					end
				}
			},
			WithoutResponse = {
				fixtures = {
					path = "/without/v1",
					load = function()
						return { other = "x" }
					end
				}
			},
			NoFixtures = {}
		})
		ExpectFunction(PageFixturesModuleResult["/with/v1"]).toEqual({ status = 200, body = "{}" })
		ExpectFunction(PageFixturesModuleResult["/without/v1"]).toBeNil()
	end)
	ItFunction("fails naming every colliding path and its pages when two pages declare one path with different bodies, and allows identical bodies", function()
		-- upvalues: ExpectFunction (upval), PageFixturesModule (upval)
		local function declaring(Response)
			return {
				fixtures = {
					path = "/shared/v1",
					load = function()
						-- upvalues: Response (copy)
						return { response = Response }
					end
				}
			}
		end
		
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), declaring (copy)
			PageFixturesModule({
				AlphaPage = declaring("one"),
				BetaPage = declaring("two")
			})
		end).toThrow("AlphaPage")
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), declaring (copy)
			PageFixturesModule({
				AlphaPage = declaring("one"),
				BetaPage = declaring("two")
			})
		end).toThrow("BetaPage")
		
		local function declaringAt(Path, Response)
			return {
				fixtures = {
					path = Path,
					load = function()
						-- upvalues: Response (copy)
						return { response = Response }
					end
				}
			}
		end
		
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), declaringAt (copy)
			PageFixturesModule({
				A1 = declaringAt("/a/v1", "x"),
				A2 = declaringAt("/a/v1", "y"),
				B1 = declaringAt("/b/v1", "x"),
				B2 = declaringAt("/b/v1", "y")
			})
		end).toThrow("/a/v1: pages A1 and A2")
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), declaringAt (copy)
			PageFixturesModule({
				A1 = declaringAt("/a/v1", "x"),
				A2 = declaringAt("/a/v1", "y"),
				B1 = declaringAt("/b/v1", "x"),
				B2 = declaringAt("/b/v1", "y")
			})
		end).toThrow("/b/v1: pages B1 and B2")
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), declaring (copy)
			PageFixturesModule({
				AlphaPage = declaring("one"),
				BetaPage = declaring("one"),
				GammaPage = declaring("two")
			})
		end).toThrow("pages AlphaPage, BetaPage and GammaPage")
		ExpectFunction(PageFixturesModule({
			AlphaPage = declaring("same"),
			BetaPage = declaring("same")
		})["/shared/v1"]).toEqual({ status = 200, body = "same" })
	end)
	ItFunction("serves MockBundledSduiPage's page path from its own response, which maps the bundled component and carries the template for sessions outside en_us", function()
		-- upvalues: Parent (upval), PageFixturesModule (upval), ExpectFunction (upval), HttpService (upval)
		local DevPagesModule = require(Parent.DevPages.DevPages)
		local Fixtures = DevPagesModule.MockBundledSduiPage.fixtures
		local MockBundledSduiPageV1Page = PageFixturesModule({
			MockBundledSduiPage = {
				fixtures = {
					path = Fixtures.path,
					load = function()
						-- upvalues: Parent (upval)
						return (require(Parent.MockBundledSduiPage.Data.Generated.MockBundledSduiPageFixtures))
					end
				}
			}
		})["/mock-bundled-sdui-page/v1/page"]
		ExpectFunction(MockBundledSduiPageV1Page).never.toBeNil()
		local Data = HttpService:JSONDecode(MockBundledSduiPageV1Page.body)
		ExpectFunction(Data.pageEntries[1].pageEntry.robloxComponent).toBe("MockBundledBody")
		ExpectFunction(Data.templates["mock-bundled-body-v1"]).never.toBeNil()
		ExpectFunction(DevPagesModule.MockSduiPage.fixtures.path).never.toBe(Fixtures.path)
	end)
	ItFunction("serves the files a page's servedAt.json maps at their request paths", function()
		-- upvalues: PageFixturesModule (upval), ExpectFunction (upval)
		ExpectFunction(PageFixturesModule({
			Page = {
				fixtures = {
					path = "/page/v1",
					load = function()
						return { other = "x", servedAt = "{\"other\":\"/other/v1\"}" }
					end
				}
			}
		})["/other/v1"]).toEqual({ status = 200, body = "x" })
	end)
	ItFunction("serves a servedAt.json file declared with a proto as that message, encoded", function()
		-- upvalues: PageFixturesModule (upval), HttpService (upval), ExpectFunction (upval), EncodeProtoFixtureModule (upval)
		local Proto = {
			package = "apppageplatform.templates.template_api_messages",
			response = "GetTemplatesResponse",
			streamed = false
		}
		local TemplatesV1 = PageFixturesModule({
			Page = {
				fixtures = {
					path = "/page/v1",
					load = function()
						-- upvalues: HttpService (upval), Proto (copy)
						return {
							templates = "{\"component_mappings\":[{\"display_location\":\"DISPLAY_LOCATION_CHARTS\"}]}",
							servedAt = HttpService:JSONEncode({ templates = { path = "/templates/v1", proto = Proto } })
						}
					end
				}
			}
		})["/templates/v1"]
		ExpectFunction(TemplatesV1).toEqual({
			status = 200,
			body = EncodeProtoFixtureModule(Proto, "{\"component_mappings\":[{\"display_location\":\"DISPLAY_LOCATION_CHARTS\"}]}")
		})
		ExpectFunction(TemplatesV1.body).never.toBe("")
	end)
	ItFunction("serves a streamed servedAt.json proto entry's frames as chunks, as a streamed page response", function()
		-- upvalues: Callback (upval), Parent (upval), HttpService (upval), PageFixturesModule (upval), EncodeProtoFixtureModule (upval), ExpectFunction (upval)
		Callback()
		local Fixtures = require(Parent.PageFixtures.PageFixtures).Charts.fixtures
		local Proto = {
			streamed = true,
			package = Fixtures.proto.package,
			response = Fixtures.proto.response
		}
		local Json = HttpService:JSONEncode({
			provenance = { platform = "PLATFORM_APP" },
			frames = { { templates = {} }, { templates = {} } }
		})
		local PageFixturesModuleResult = PageFixturesModule({
			Page = {
				fixtures = {
					path = "/page/v1",
					load = function()
						-- upvalues: Json (copy), HttpService (upval), Proto (copy)
						return {
							stream = Json,
							servedAt = HttpService:JSONEncode({ stream = { path = "/stream/v1", proto = Proto } })
						}
					end
				}
			}
		})
		local EncodeProtoFixtureModuleResult, EncodeProtoFixtureModuleResult2 = EncodeProtoFixtureModule(Proto, Json)
		ExpectFunction(EncodeProtoFixtureModuleResult2).never.toBeNil()
		ExpectFunction(PageFixturesModuleResult["/stream/v1"]).toEqual({
			status = 200,
			body = EncodeProtoFixtureModuleResult,
			chunks = EncodeProtoFixtureModuleResult2
		})
	end)
	ItFunction("fails naming the path and both pages when a servedAt.json path collides with another page's response path or servedAt path, and allows identical bodies", function()
		-- upvalues: PageFixturesModule (upval), ExpectFunction (upval)
		local function withServedAt(Path, Response, Extra)
			return {
				fixtures = {
					path = Path,
					load = function()
						-- upvalues: Response (copy), Extra (copy)
						return {
							servedAt = "{\"extra\":\"/extra/v1\"}",
							response = Response,
							extra = Extra
						}
					end
				}
			}
		end
		
		local function respondingAtExtra(Response)
			return {
				fixtures = {
					path = "/extra/v1",
					load = function()
						-- upvalues: Response (copy)
						return { response = Response }
					end
				}
			}
		end
		
		local function _(p1)
			-- upvalues: PageFixturesModule (upval), ExpectFunction (upval)
			local Success, Result = pcall(PageFixturesModule, p1)
			ExpectFunction(Success).toBe(false)
			
			return Result
		end
		
		local Success, Result = pcall(PageFixturesModule, {
			Owner = respondingAtExtra("one"),
			Extra = withServedAt("/extra-page/v1", nil, "two")
		})
		ExpectFunction(Success).toBe(false)
		ExpectFunction(Result).toEqual(ExpectFunction.stringContaining("/extra/v1: pages Extra and Owner"))
		local Success1, Result1 = pcall(PageFixturesModule, {
			First = withServedAt("/first/v1", nil, "one"),
			Second = withServedAt("/second/v1", nil, "two")
		})
		ExpectFunction(Success1).toBe(false)
		ExpectFunction(Result1).toEqual(ExpectFunction.stringContaining("/extra/v1: pages First and Second"))
		ExpectFunction(PageFixturesModule({
			Owner = respondingAtExtra("same"),
			Extra = withServedAt("/extra-page/v1", nil, "same")
		})["/extra/v1"]).toEqual({ status = 200, body = "same" })
		ExpectFunction(PageFixturesModule({
			First = withServedAt("/first/v1", nil, "same"),
			Second = withServedAt("/second/v1", nil, "same")
		})["/extra/v1"]).toEqual({ status = 200, body = "same" })
	end)
	ItFunction("serves ChartsSortDetail's sorts metadata at the path its ViewModel requests", function()
		-- upvalues: PageFixturesModule (upval), Parent (upval), ExpectFunction (upval)
		ExpectFunction(PageFixturesModule({
			ChartsSortDetail = {
				fixtures = {
					path = "/charts-api/v1/charts-sort-detail",
					load = function()
						-- upvalues: Parent (upval)
						return (require(Parent.Dev.ChartsSortDetailDev.Generated.ChartsSortDetailDevFixtures))
					end
				}
			}
		})["/charts-api/v1/get-sorts-metadata"]).never.toBeNil()
	end)
	ItFunction("decodes the vendored Charts response as a GetChartsPageResponse with a root entry", function()
		-- upvalues: Parent (upval), ServiceContractsProtoModule (upval), EncodeProtoFixtureModule (upval), ExpectFunction (upval)
		local DecodeResult = ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageResponse.decode(buffer.fromstring((EncodeProtoFixtureModule(require(Parent.PageFixtures.PageFixtures).Charts.fixtures.proto, require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures).response))))
		ExpectFunction(DecodeResult.page_entries[1]).never.toBeNil()
		ExpectFunction((next(DecodeResult.templates))).never.toBeNil()
	end)
	ItFunction("keeps a served fixture's list content through the proto decode", function()
		-- upvalues: Callback (upval), Parent (upval), PageFixturesModule (upval), ServiceContractsProtoModule (upval), SduiProtobufResponseHelpers (upval), HttpService (upval), ExpectFunction (upval)
		Callback()
		local Fixtures = require(Parent.PageFixtures.PageFixtures).Charts.fixtures
		local ResponseList = Fixtures.load().responseList
		ExpectFunction(SduiProtobufResponseHelpers.parsePageEntriesFromResponse((ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageResponse.decode(buffer.fromstring(PageFixturesModule({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: ResponseList (copy)
						return { response = ResponseList }
					end
				}
			}
		})[Fixtures.path].body))))[1].surfacing.fullPage.listContent.itemsProp).toBe(HttpService:JSONDecode(ResponseList).page_entries[1].page_entry.surfacing.fullPage.listContent.itemsProp)
	end)
	ItFunction("serves ChartsSortDetail's response without the mock sort detail page's list content", function()
		-- upvalues: Callback (upval), Parent (upval), PageFixturesModule (upval), ServiceContractsProtoModule (upval), ExpectFunction (upval), SduiProtobufResponseHelpers (upval)
		Callback()
		local Proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsSortDetailRequest",
			response = "GetChartsSortDetailResponse"
		}
		local ChartsSortDetailDevFixturesModule = require(Parent.Dev.ChartsSortDetailDev.Generated.ChartsSortDetailDevFixtures)
		local MockSortDetailListFixturesModule = require(Parent.MockSortDetailList.Data.Generated.MockSortDetailListFixtures)
		ExpectFunction(SduiProtobufResponseHelpers.parsePageEntriesFromResponse((ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsSortDetailResponse.decode(buffer.fromstring(PageFixturesModule({
			ChartsSortDetail = {
				fixtures = {
					path = "/charts-api/v1/charts-sort-detail",
					proto = Proto,
					load = function()
						-- upvalues: ChartsSortDetailDevFixturesModule (copy)
						return ChartsSortDetailDevFixturesModule
					end
				}
			},
			MockSortDetailList = {
				fixtures = {
					path = "/mock-sort-detail-list/v1/page",
					proto = Proto,
					load = function()
						-- upvalues: MockSortDetailListFixturesModule (copy)
						return MockSortDetailListFixturesModule
					end
				}
			}
		})["/charts-api/v1/charts-sort-detail"].body))))[1].surfacing).toBeNil()
	end)
	ItFunction("fails when two pages on different paths set different list content for one root identifier", function()
		-- upvalues: Callback (upval), Parent (upval), ExpectFunction (upval), PageFixturesModule (upval)
		Callback()
		local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
		local Proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsPageRequest",
			response = "GetChartsPageResponse"
		}
		
		local function page(Path, ResponseList)
			-- upvalues: Proto (copy)
			return {
				fixtures = {
					path = Path,
					proto = Proto,
					load = function()
						-- upvalues: ResponseList (copy)
						return { response = ResponseList }
					end
				}
			}
		end
		
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), page (copy), ChartsDevFixturesModule (copy)
			PageFixturesModule({
				AlphaPage = page("/alpha/v1", ChartsDevFixturesModule.response),
				BetaPage = page("/beta/v1", ChartsDevFixturesModule.responseList)
			})
		end).toThrow("AlphaPage and BetaPage")
		ExpectFunction(PageFixturesModule({
			AlphaPage = page("/alpha/v1", ChartsDevFixturesModule.responseList),
			BetaPage = page("/beta/v1", ChartsDevFixturesModule.responseList)
		})["/beta/v1"]).never.toBeNil()
	end)
	ItFunction("keeps nothing process-wide from a rejected fixture set", function()
		-- upvalues: Callback (upval), Parent (upval), HttpService (upval), ServiceContractsProtoModule (upval), SduiProtobufResponseHelpers (upval), PageFixturesModule (upval), ExpectFunction (upval), EncodeProtoFixtureModule (upval)
		Callback()
		local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
		local Proto = {
			package = "apppageplatform.charts.charts_page",
			response = "GetChartsPageResponse",
			streamed = false
		}
		
		local function page(Path, Response)
			-- upvalues: Proto (copy)
			return {
				fixtures = {
					path = Path,
					proto = Proto,
					load = function()
						-- upvalues: Response (copy)
						return { response = Response }
					end
				}
			}
		end
		
		local function variant(p1, ItemsProp)
			-- upvalues: HttpService (upval), ChartsDevFixturesModule (copy)
			local Data = HttpService:JSONDecode(ChartsDevFixturesModule.responseList)
			local PageEntry = Data.page_entries[1].page_entry
			PageEntry.identifier = p1 or PageEntry.identifier
			PageEntry.surfacing.fullPage.listContent.itemsProp = ItemsProp
			
			return HttpService:JSONEncode(Data)
		end
		
		local function _(p1)
			-- upvalues: ServiceContractsProtoModule (upval), SduiProtobufResponseHelpers (upval)
			return SduiProtobufResponseHelpers.parsePageEntriesFromResponse((ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageResponse.decode(buffer.fromstring(p1))))[1]
		end
		
		local Body = PageFixturesModule({
			AlphaPage = page("/alpha/v1", ChartsDevFixturesModule.responseList)
		})["/alpha/v1"].body
		local ListContent = HttpService:JSONDecode(ChartsDevFixturesModule.responseList).page_entries[1].page_entry.surfacing.fullPage.listContent
		local Data = HttpService:JSONDecode(ChartsDevFixturesModule.responseList)
		local PageEntry = Data.page_entries[1].page_entry
		PageEntry.identifier = "only-in-the-rejected-set"
		PageEntry.surfacing.fullPage.listContent.itemsProp = "itemsOnlyRejected"
		local Json = HttpService:JSONEncode(Data)
		ExpectFunction((pcall(PageFixturesModule, {
			BetaPage = page("/beta/v1", variant(nil, "itemsTwo")),
			GammaPage = page("/gamma/v1", variant(nil, "itemsThree")),
			DeltaPage = page("/delta/v1", Json)
		}))).toBe(false)
		ExpectFunction(SduiProtobufResponseHelpers.parsePageEntriesFromResponse((ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageResponse.decode(buffer.fromstring(Body))))[1].surfacing.fullPage.listContent.itemsProp).toBe(ListContent.itemsProp)
		local ParsePageEntriesFromResponseResultEntry = SduiProtobufResponseHelpers.parsePageEntriesFromResponse((ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageResponse.decode(buffer.fromstring((EncodeProtoFixtureModule(Proto, Json))))))[1]
		ExpectFunction(ParsePageEntriesFromResponseResultEntry.identifier).toBe("only-in-the-rejected-set")
		local Surfacing = ParsePageEntriesFromResponseResultEntry.surfacing
		local FullPage = if Surfacing then Surfacing.fullPage else nil
		ExpectFunction(if FullPage then FullPage.listContent else nil).toBeNil()
	end)
	ItFunction("treats an empty root identifier as none, so two pages with one can hold different list content", function()
		-- upvalues: Callback (upval), Parent (upval), HttpService (upval), ExpectFunction (upval), PageFixturesModule (upval)
		Callback()
		local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
		local Proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsPageRequest",
			response = "GetChartsPageResponse"
		}
		
		local function page(Path, ItemsProp)
			-- upvalues: HttpService (upval), ChartsDevFixturesModule (copy), Proto (copy)
			local Data = HttpService:JSONDecode(ChartsDevFixturesModule.responseList)
			local PageEntry = Data.page_entries[1].page_entry
			PageEntry.identifier = ""
			PageEntry.surfacing.fullPage.listContent.itemsProp = ItemsProp
			local Json = HttpService:JSONEncode(Data)
			
			return {
				fixtures = {
					path = Path,
					proto = Proto,
					load = function()
						-- upvalues: Json (copy)
						return { response = Json }
					end
				}
			}
		end
		
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), page (copy)
			PageFixturesModule({
				AlphaPage = page("/alpha/v1", "itemsOne"),
				BetaPage = page("/beta/v1", "itemsTwo")
			})
		end).never.toThrow()
	end)
	ItFunction("reports a root identifier conflict and a path collision together, naming both", function()
		-- upvalues: Callback (upval), Parent (upval), PageFixturesModule (upval), ExpectFunction (upval)
		Callback()
		local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
		local Proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsPageRequest",
			response = "GetChartsPageResponse"
		}
		
		local function page(Path, Response)
			-- upvalues: Proto (copy)
			return {
				fixtures = {
					path = Path,
					proto = Proto,
					load = function()
						-- upvalues: Response (copy)
						return { response = Response }
					end
				}
			}
		end
		
		local function plain(Path, Response)
			return {
				fixtures = {
					path = Path,
					load = function()
						-- upvalues: Response (copy)
						return { response = Response }
					end
				}
			}
		end
		
		local Success, Result = pcall(PageFixturesModule, {
			AlphaPage = page("/alpha/v1", ChartsDevFixturesModule.response),
			BetaPage = page("/beta/v1", ChartsDevFixturesModule.responseList),
			GammaPage = plain("/gamma/v1", "one"),
			DeltaPage = plain("/gamma/v1", "two")
		})
		ExpectFunction(Success).toBe(false)
		ExpectFunction(Result).toContain("AlphaPage and BetaPage")
		ExpectFunction(Result).toContain("/gamma/v1: pages DeltaPage and GammaPage")
	end)
	ItFunction("fails when two pages on different paths differ only in the itemsProp of one root identifier's list content", function()
		-- upvalues: Callback (upval), Parent (upval), HttpService (upval), ExpectFunction (upval), PageFixturesModule (upval)
		Callback()
		local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
		local Proto = {
			package = "apppageplatform.charts.charts_page",
			request = "GetChartsPageRequest",
			response = "GetChartsPageResponse"
		}
		
		local function page(Path, ItemsProp)
			-- upvalues: HttpService (upval), ChartsDevFixturesModule (copy), Proto (copy)
			local Data = HttpService:JSONDecode(ChartsDevFixturesModule.responseList)
			Data.page_entries[1].page_entry.surfacing.fullPage.listContent.itemsProp = ItemsProp
			local Json = HttpService:JSONEncode(Data)
			
			return {
				fixtures = {
					path = Path,
					proto = Proto,
					load = function()
						-- upvalues: Json (copy)
						return { response = Json }
					end
				}
			}
		end
		
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), page (copy)
			PageFixturesModule({
				AlphaPage = page("/alpha/v1", "itemsOne"),
				BetaPage = page("/beta/v1", "itemsTwo")
			})
		end).toThrow("AlphaPage and BetaPage")
	end)
	ItFunction("fails when two proto pages on one path differ only in the list content the proto encode drops", function()
		-- upvalues: Callback (upval), Parent (upval), HttpService (upval), ExpectFunction (upval), PageFixturesModule (upval)
		Callback()
		local Fixtures = require(Parent.PageFixtures.PageFixtures).Charts.fixtures
		local ResponseList = Fixtures.load().responseList
		
		local function withItemsProp(ItemsProp)
			-- upvalues: HttpService (upval), ResponseList (copy), Fixtures (copy)
			local Data = HttpService:JSONDecode(ResponseList)
			Data.page_entries[1].page_entry.surfacing.fullPage.listContent.itemsProp = ItemsProp
			local Json = HttpService:JSONEncode(Data)
			
			return {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: Json (copy)
						return { response = Json }
					end
				}
			}
		end
		
		ExpectFunction(function()
			-- upvalues: PageFixturesModule (upval), withItemsProp (copy)
			PageFixturesModule({
				AlphaPage = withItemsProp("itemsOne"),
				BetaPage = withItemsProp("itemsTwo")
			})
		end).toThrow(`{Fixtures.path}: pages AlphaPage and BetaPage`)
		ExpectFunction(PageFixturesModule({
			AlphaPage = withItemsProp("same"),
			BetaPage = withItemsProp("same")
		})[Fixtures.path]).never.toBeNil()
	end)
	ItFunction("serves a recorded stream's frames, one length-prefixed frame per entry in order", function()
		-- upvalues: Callback (upval), Parent (upval), HttpService (upval), ExpectFunction (upval), PageFixturesModule (upval), ServiceContractsProtoModule (upval)
		Callback()
		local Fixtures = require(Parent.PageFixtures.PageFixtures).Charts.fixtures
		local Templates = HttpService:JSONDecode(Fixtures.load().response).templates
		local List = {}
		
		for template in Templates do
			table.insert(List, template)
		end
		table.sort(List)
		ExpectFunction(#List >= 3).toBe(true)
		local Frames = {}
		
		for i = 1, 3 do
			table.insert(Frames, { templates = { [List[i]] = Templates[List[i]] } })
		end
		local PageFixturesModuleResultEntry = PageFixturesModule({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = {
						streamed = true,
						package = Fixtures.proto.package,
						response = Fixtures.proto.response
					},
					load = function()
						-- upvalues: HttpService (upval), Frames (copy)
						return {
							response = HttpService:JSONEncode({
								provenance = { platform = "PLATFORM_APP" },
								frames = Frames
							})
						}
					end
				}
			}
		})[Fixtures.path]
		local Chunks = PageFixturesModuleResultEntry.chunks
		ExpectFunction(#Chunks).toBe(3)
		ExpectFunction(table.concat(Chunks)).toBe(PageFixturesModuleResultEntry.body)
		local ExtractFramesResult = require(Parent.SduiPage.Streaming.SduiStreamingResponseUtilities).extractFrames(PageFixturesModuleResultEntry.body)
		ExpectFunction(#ExtractFramesResult).toBe(3)
		
		for i1 = 1, 3 do
			local DecodeResult = ServiceContractsProtoModule.apppageplatform.charts.charts_page.GetChartsPageResponse.decode(buffer.fromstring(ExtractFramesResult[i1]))
			ExpectFunction(DecodeResult.templates[List[i1]]).never.toBeNil()
			ExpectFunction(DecodeResult.templates[List[i1 % 3 + 1]]).toBeNil()
		end
	end)
end)