local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DevPagesModule = require(Parent.DevPages.DevPages)
local CreateResult = require(Parent.DevPages.DevPagesRoot).create()
local DemoGroupsModule = require(script.Parent.demoGroups)

local function listedIn()
	-- upvalues: DemoGroupsModule (copy), ExpectFunction (copy)
	local Ids = {}
	
	for _, group in DemoGroupsModule.groups do
		for _, route in group.routes do
			ExpectFunction(Ids[route]).toBeNil()
			Ids[route] = group.id
		end
	end
	return Ids
end

DescribeFunction("demoGroups", function()
	-- upvalues: ItFunction (copy), listedIn (copy), DevPagesModule (copy), CreateResult (copy), DemoGroupsModule (copy), ExpectFunction (copy)
	ItFunction("places every registry route in one group, or opened by a listed owner", function()
		-- upvalues: listedIn (upval), DevPagesModule (upval), CreateResult (upval), DemoGroupsModule (upval), ExpectFunction (upval)
		local ListedInResult = listedIn()
		local List = {}
		
		for i, value in DevPagesModule do
			local HasGetResult: boolean = CreateResult.get(i) ~= nil or CreateResult.getTransient(i) ~= nil
			
			if value.route ~= nil and HasGetResult and i ~= "DemoList" and ListedInResult[i] == nil and DemoGroupsModule.openedBy[i] == nil and DemoGroupsModule.ofOtherApps[i] == nil then
				table.insert(List, i)
			end
		end
		table.sort(List)
		ExpectFunction(List).toEqual({})
		
		for i1, value1 in DemoGroupsModule.openedBy do
			ExpectFunction(ListedInResult[i1]).toBeNil()
			ExpectFunction(ListedInResult[value1]).toBeDefined()
		end
	end)
	ItFunction("names only routes the registry has", function()
		-- upvalues: listedIn (upval), DevPagesModule (upval), DemoGroupsModule (upval), ExpectFunction (upval)
		local List = {}
		
		for i in listedIn() do
			if DevPagesModule[i] == nil then
				table.insert(List, i)
			end
		end
		for i1 in DemoGroupsModule.openedBy do
			if DevPagesModule[i1] == nil then
				table.insert(List, i1)
			end
		end
		table.sort(List)
		ExpectFunction(List).toEqual({})
	end)
	ItFunction("builds the groups in catalog order with nothing left ungrouped", function()
		-- upvalues: DemoGroupsModule (upval), DevPagesModule (upval), CreateResult (upval), ExpectFunction (upval)
		local DemoList = DemoGroupsModule.build(DevPagesModule, CreateResult, {}, "DemoList")
		ExpectFunction(#DemoList).toBe(#DemoGroupsModule.groups)
		
		for i, value in DemoList do
			ExpectFunction(value.id).toBe(DemoGroupsModule.groups[i].id)
			ExpectFunction(value.description ~= "").toBe(true)
		end
		ExpectFunction(DemoList[1].entries[1]).toEqual({
			name = "MockRootDiscovery",
			label = "MockRootDiscovery",
			openItems = {}
		})
	end)
	ItFunction("skips the demo page and puts an uncatalogued route last, under Not grouped", function()
		-- upvalues: DevPagesModule (upval), CreateResult (upval), DemoGroupsModule (upval), ExpectFunction (upval)
		local Copy = table.clone(DevPagesModule)
		Copy.DemoList = { title = "Previews", route = { kind = "page" } }
		Copy.MockNewPage = { title = "New", route = { kind = "page" } }
		local Copy1 = table.clone(CreateResult)
		
		function Copy1.get(p1)
			-- upvalues: CreateResult (upval)
			return if p1 == "MockNewPage" then {} else CreateResult.get(p1)
		end
		
		local DemoList = DemoGroupsModule.build(Copy, Copy1, { MockNewPage = { "R4" } }, "DemoList")
		local Demo = DemoList[#DemoList]
		ExpectFunction(Demo.id).toBe("ungrouped")
		ExpectFunction(Demo.title).toBe("Not grouped")
		ExpectFunction(Demo.entries).toEqual({
			{
				name = "MockNewPage",
				label = "MockNewPage",
				openItems = { "R4" }
			}
		})
		
		for _, value in DemoList do
			for _, entry in value.entries do
				ExpectFunction(entry.name).never.toBe("DemoList")
			end
		end
	end)
end)