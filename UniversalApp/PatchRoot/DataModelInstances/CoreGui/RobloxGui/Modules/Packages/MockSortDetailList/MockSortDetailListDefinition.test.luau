local MockSortDetailList = script:FindFirstAncestor("MockSortDetailList")
local Parent = MockSortDetailList.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local HttpService = game:GetService("HttpService")
local MockSortDetailListDefinitionModule = require(MockSortDetailList.Generated.MockSortDetailListDefinition)
local MockSortDetailListFixturesModule = require(MockSortDetailList.Data.Generated.MockSortDetailListFixtures)
local ChartsSortDetailDefinitionModule = require(Parent.ChartsSortDetail.Generated.ChartsSortDetailDefinition)

local function surfaceKeyLiterals(List1, List)
	-- upvalues: surfaceKeyLiterals (copy)
	if type(List1) ~= "table" then return end
	for i, value in List1 do
		if i == "surfaceKey" and type(value) == "table" and type(value.literal) == "string" then
			table.insert(List, value.literal)
		end
		surfaceKeyLiterals(value, List)
	end
end

DescribeFunction("MockSortDetailList surface", function()
	-- upvalues: ItFunction (copy), HttpService (copy), MockSortDetailListFixturesModule (copy), surfaceKeyLiterals (copy), ExpectFunction (copy), MockSortDetailListDefinitionModule (copy), ChartsSortDetailDefinitionModule (copy)
	ItFunction("SHOULD give every template that carries its surfaceKey an id of its own", function()
		-- upvalues: HttpService (upval), MockSortDetailListFixturesModule (upval), surfaceKeyLiterals (upval), ExpectFunction (upval)
		local Count = 0
		
		for i, template in HttpService:JSONDecode(MockSortDetailListFixturesModule.response).templates do
			local t = {}
			surfaceKeyLiterals(template, t)
			
			if #t > 0 then
				Count += 1
				ExpectFunction((string.sub(i, 1, 22))).toBe("mock-sort-detail-list-")
			end
		end
		ExpectFunction(Count > 0).toBe(true)
	end)
	ItFunction("SHOULD carry its own surfaceKey in every fixture action and its own surface load time event", function()
		-- upvalues: surfaceKeyLiterals (upval), HttpService (upval), MockSortDetailListFixturesModule (upval), ExpectFunction (upval), MockSortDetailListDefinitionModule (upval), ChartsSortDetailDefinitionModule (upval)
		local t = {}
		surfaceKeyLiterals(HttpService:JSONDecode(MockSortDetailListFixturesModule.response), t)
		ExpectFunction(#t > 0).toBe(true)
		
		for _, value in t do
			ExpectFunction(value).toBe(MockSortDetailListDefinitionModule.sduiPage.surfaceKey)
		end
		ExpectFunction(MockSortDetailListDefinitionModule.sduiPage.surfaceKey).never.toBe(ChartsSortDetailDefinitionModule.sduiPage.surfaceKey)
		ExpectFunction(MockSortDetailListDefinitionModule.surfaceLoadTime).never.toBe(ChartsSortDetailDefinitionModule.surfaceLoadTime)
	end)
end)