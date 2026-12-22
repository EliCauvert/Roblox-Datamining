local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local LogAllowlistedResponseModule = require(script.Parent.Parent.Parent.logAllowlistedResponse)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local InstallAppSduiModule = require(Parent.AppSdui.installAppSdui)
local RegisterAppSduiModule = require(Parent.AppSdui.View.React.registerAppSdui)
local PageFixturesModule = require(script.Parent.Parent.Parent.pageFixtures)
local ChartsDevFixturesModule = require(Parent.Dev.ChartsDev.Generated.ChartsDevFixtures)
local PageFixturesModule1 = require(Parent.PageFixtures.PageFixtures)
local HttpService = game:GetService("HttpService")
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("logAllowlistedResponse of a protobuf response", function()
	-- upvalues: DescribeFunction (copy), PageFixturesModule1 (copy), HttpService (copy), ChartsDevFixturesModule (copy), PageFixturesModule (copy), Callback (copy), InstallAppSduiModule (copy), RegisterAppSduiModule (copy), LogAllowlistedResponseModule (copy), ItFunction (copy), ExpectFunction (copy)
	DescribeFunction("a protobuf response", function()
		-- upvalues: PageFixturesModule1 (upval), HttpService (upval), ChartsDevFixturesModule (upval), PageFixturesModule (upval), Callback (upval), InstallAppSduiModule (upval), RegisterAppSduiModule (upval), LogAllowlistedResponseModule (upval), ItFunction (upval), ExpectFunction (upval)
		local Fixtures = PageFixturesModule1.Charts.fixtures
		local Data = HttpService:JSONDecode(ChartsDevFixturesModule.response)
		Data.page_entries = HttpService:JSONDecode(ChartsDevFixturesModule.placeholdersFirstPage).page_entries
		local Body = PageFixturesModule({
			Charts = {
				fixtures = {
					path = Fixtures.path,
					proto = Fixtures.proto,
					load = function()
						-- upvalues: HttpService (upval), Data (copy)
						return { response = HttpService:JSONEncode(Data) }
					end
				}
			}
		})[Fixtures.path].body
		
		local function captureProto(p1)
			-- upvalues: Callback (upval), InstallAppSduiModule (upval), RegisterAppSduiModule (upval), LogAllowlistedResponseModule (upval), Fixtures (copy), Body (copy)
			Callback()
			InstallAppSduiModule({})
			RegisterAppSduiModule()
			local List = {}
			LogAllowlistedResponseModule.log(Fixtures.path, Body, Fixtures.path, function(p2)
				-- upvalues: List (copy)
				table.insert(List, p2)
			end, p1)
			
			return List
		end
		
		ItFunction("prints the summary: the built feed's order and per entry component type and is_placeholder", function()
			-- upvalues: captureProto (copy), ExpectFunction (upval), LogAllowlistedResponseModule (upval), Fixtures (copy)
			local CaptureProtoResult = captureProto(false)
			ExpectFunction(#CaptureProtoResult).toBe(1)
			ExpectFunction(CaptureProtoResult[1]).toContain(`{LogAllowlistedResponseModule.PREFIX} {Fixtures.path}`)
			ExpectFunction(CaptureProtoResult[1]).toContain("charts_feed.feedItems entry_order: ")
			ExpectFunction(CaptureProtoResult[1]).toContain("is_placeholder=false")
			ExpectFunction(CaptureProtoResult[1]).toContain("is_placeholder=true")
		end)
		ItFunction("also prints the decoded table as JSON with LogResponseBodiesFull", function()
			-- upvalues: captureProto (copy), ExpectFunction (upval)
			local CaptureProtoResult = captureProto(true)
			ExpectFunction(#CaptureProtoResult).toBe(2)
			ExpectFunction(CaptureProtoResult[2]).toContain("page_entries")
		end)
	end)
end)