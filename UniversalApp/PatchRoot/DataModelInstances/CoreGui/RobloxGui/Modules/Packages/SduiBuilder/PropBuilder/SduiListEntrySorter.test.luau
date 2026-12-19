local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local AfterAllFunction = JestGlobalsModule.afterAll
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
JestGlobalsModule.beforeEach(function()
	-- upvalues: Callback (copy)
	Callback()
end)
local SduiListEntrySorterModule = require(script.Parent.SduiListEntrySorter)
local GetPropBuilderModule = require(SduiBuilder.PropBuilder.getPropBuilder)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local _ = function()
	-- upvalues: Jest (copy), GetPropBuilderModule (copy)
	return {
		appPage = "TestPage",
		debugName = "TestSorter",
		getTemplateForRobloxComponent = Jest.fn(),
		getPropBuilder = GetPropBuilderModule,
		resolveLocalizedLiteral = Jest.fn()
	}
end

local function int32Literal(Value)
	return {
		descriptor = { name = "Int32Prop" },
		kind = { type = "literal", value = Value }
	}
end

local function int32Binding(Value)
	return {
		descriptor = { name = "Int32Prop" },
		kind = { type = "binding_path", value = Value }
	}
end

local function stringArrayLiteral(Items)
	return {
		descriptor = { name = "StringArrayProp" },
		kind = { type = "literal", value = { items = Items } }
	}
end

local function stringArrayBinding(Value)
	return {
		descriptor = { name = "StringArrayProp" },
		kind = { type = "binding_path", value = Value }
	}
end

local function makeEntry(Identifier, p1)
	-- upvalues: int32Literal (copy)
	return {
		sourceMode = "literal",
		inputs = nil,
		isInline = false,
		item = { identifier = Identifier },
		identifier = Identifier,
		template = { kind = { value = { shared = {} } } },
		sortRankProp = if p1 == nil then nil else int32Literal(p1)
	}
end

local _ = function(List)
	local Identifiers = {}
	
	for _, value in List do
		table.insert(Identifiers, value.identifier)
	end
	return Identifiers
end

local function callApplyOrder(p1, EntryOrder, p2)
	-- upvalues: SduiListEntrySorterModule (copy), Jest (copy), GetPropBuilderModule (copy)
	local t = {}
	local P10 = p2 or {}
	
	return SduiListEntrySorterModule.applyOrder(p1, EntryOrder, false, function()
		-- upvalues: t (copy)
		return t
	end, function()
		-- upvalues: P10 (copy)
		return P10
	end, {
		appPage = "TestPage",
		debugName = "TestSorter",
		getTemplateForRobloxComponent = Jest.fn(),
		getPropBuilder = GetPropBuilderModule,
		resolveLocalizedLiteral = Jest.fn()
	}, nil)
end

DescribeFunction("SduiListEntrySorter.applyOrder", function()
	-- upvalues: AfterAllFunction (copy), Jest (copy), DescribeFunction (copy), ItFunction (copy), makeEntry (copy), ExpectFunction (copy), callApplyOrder (copy), stringArrayLiteral (copy), stringArrayBinding (copy), int32Binding (copy)
	AfterAllFunction(function()
		-- upvalues: Jest (upval)
		Jest.clearAllMocks()
	end)
	DescribeFunction("no ordering", function()
		-- upvalues: ItFunction (upval), makeEntry (upval), ExpectFunction (upval), callApplyOrder (upval)
		ItFunction("SHOULD return entries unchanged when neither ordering is set", function()
			-- upvalues: makeEntry (upval), ExpectFunction (upval), callApplyOrder (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({ makeEntry("a"), makeEntry("b"), (makeEntry("c")) }, nil) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "a", "b", "c" })
		end)
	end)
	DescribeFunction("ordered_identifiers only", function()
		-- upvalues: ItFunction (upval), makeEntry (upval), callApplyOrder (upval), stringArrayLiteral (upval), ExpectFunction (upval), stringArrayBinding (upval)
		ItFunction("SHOULD filter and reorder by the literal list", function()
			-- upvalues: makeEntry (upval), callApplyOrder (upval), stringArrayLiteral (upval), ExpectFunction (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({ makeEntry("a"), makeEntry("b"), (makeEntry("c")) }, (stringArrayLiteral({ "c", "a" }))) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "c", "a" })
		end)
		ItFunction("SHOULD resolve ordered_identifiers from a binding_path", function()
			-- upvalues: makeEntry (upval), callApplyOrder (upval), stringArrayBinding (upval), ExpectFunction (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({ makeEntry("a"), makeEntry("b"), (makeEntry("c")) }, stringArrayBinding("entry_order"), { entry_order = { "c", "a" } }) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "c", "a" })
		end)
	end)
	DescribeFunction("sort_rank only", function()
		-- upvalues: ItFunction (upval), makeEntry (upval), ExpectFunction (upval), callApplyOrder (upval), int32Binding (upval)
		ItFunction("SHOULD sort ascending by rank", function()
			-- upvalues: makeEntry (upval), ExpectFunction (upval), callApplyOrder (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({
				makeEntry("a", 3),
				makeEntry("b", 1),
				(makeEntry("c", 2))
			}, nil) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "b", "c", "a" })
		end)
		ItFunction("SHOULD place unranked entries at the end in source order", function()
			-- upvalues: makeEntry (upval), ExpectFunction (upval), callApplyOrder (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({
				makeEntry("a"),
				makeEntry("b", 2),
				makeEntry("c"),
				(makeEntry("d", 1))
			}, nil) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "d", "b", "a", "c" })
		end)
		ItFunction("SHOULD resolve sort_rank via binding_path against each row's own data", function()
			-- upvalues: int32Binding (upval), ExpectFunction (upval), callApplyOrder (upval)
			local function entryWithRankBinding(Identifier, Popularity_rank)
				-- upvalues: int32Binding (upval)
				return {
					sourceMode = "data",
					inputs = nil,
					isInline = false,
					item = {
						identifier = Identifier,
						popularity_rank = Popularity_rank
					},
					identifier = Identifier,
					template = { kind = { value = { shared = {} } } },
					sortRankProp = int32Binding("popularity_rank")
				}
			end
			
			local Identifiers = {}
			
			for _, value in callApplyOrder({
				entryWithRankBinding("a", 3),
				entryWithRankBinding("b", 1),
				(entryWithRankBinding("c", 2))
			}, nil) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "b", "c", "a" })
		end)
	end)
	DescribeFunction("composition of ordered_identifiers and sort_rank", function()
		-- upvalues: ItFunction (upval), makeEntry (upval), callApplyOrder (upval), stringArrayLiteral (upval), ExpectFunction (upval)
		ItFunction("SHOULD let sort_rank refine within the base order", function()
			-- upvalues: makeEntry (upval), callApplyOrder (upval), stringArrayLiteral (upval), ExpectFunction (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({ makeEntry("a"), makeEntry("b"), (makeEntry("c", 1)) }, (stringArrayLiteral({ "a", "b", "c" }))) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "c", "a", "b" })
		end)
		ItFunction("SHOULD rank-sort only the surviving subset", function()
			-- upvalues: makeEntry (upval), callApplyOrder (upval), stringArrayLiteral (upval), ExpectFunction (upval)
			local Identifiers = {}
			
			for _, value in callApplyOrder({
				makeEntry("a", 10),
				makeEntry("b", 1),
				makeEntry("c", 5),
				(makeEntry("d", 2))
			}, (stringArrayLiteral({ "a", "c" }))) do
				table.insert(Identifiers, value.identifier)
			end
			ExpectFunction(Identifiers).toEqual({ "c", "a" })
		end)
	end)
end)