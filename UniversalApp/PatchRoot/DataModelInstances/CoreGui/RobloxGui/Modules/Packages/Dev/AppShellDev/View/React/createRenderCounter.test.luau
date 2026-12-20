local Parent = script:FindFirstAncestor("AppShellDev").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateRenderCounterModule = require(script.Parent.createRenderCounter)
local ActFunction = ReactTestingLibraryModule.act
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)
local Frozen = table.freeze({ key = "Page-1", name = "Page" })

local function Page(_)
	-- upvalues: TypedReactModule (copy)
	return TypedReactModule.createElement("Frame", { BackgroundTransparency = 1 })
end

local function setup(p1)
	-- upvalues: CreateRenderCounterModule (copy), Page (copy), TypedReactModule (copy), Frozen (copy), ReactTestingLibraryModule (copy), ActFunction (copy)
	local RenderCounterModule = CreateRenderCounterModule()
	local WrapRegistryResult = RenderCounterModule.wrapRegistry({
		Page = {
			name = "Page",
			load = function()
				-- upvalues: Page (upval)
				return {
					react = function()
						-- upvalues: Page (upval)
						return Page
					end
				}
			end
		}
	})
	local MemoResult = TypedReactModule.memo(function(p2)
		-- upvalues: TypedReactModule (upval), WrapRegistryResult (copy)
		return TypedReactModule.createElement(WrapRegistryResult.Page.load().react(), { entry = p2.entry })
	end)
	
	local function v11() end
	
	local function v12(_) end
	
	ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
		-- upvalues: TypedReactModule (upval), v11 (ref), v12 (ref), MemoResult (copy), Frozen (upval), p1 (copy)
		local UseStateResult, UseStateResult2 = TypedReactModule.useState(0)
		local UseStateResult1, UseStateResult2_1 = TypedReactModule.useState(true)
		
		v11 = function()
			-- upvalues: UseStateResult2 (copy), UseStateResult (copy)
			UseStateResult2(UseStateResult + 1)
		end
		
		v12 = function(p2)
			-- upvalues: UseStateResult2_1 (copy)
			UseStateResult2_1(p2)
		end
		
		return if UseStateResult1 then TypedReactModule.createElement(MemoResult, {
			entry = Frozen,
			surface = if p1 then { entry = Frozen } else nil
		}) else nil
	end))
	
	return RenderCounterModule, function()
		-- upvalues: ActFunction (upval), v11 (ref)
		ActFunction(function()
			-- upvalues: v11 (upval)
			v11()
		end)
	end, function(p2)
		-- upvalues: ActFunction (upval), v12 (ref)
		ActFunction(function()
			-- upvalues: v12 (upval), p2 (copy)
			v12(p2)
		end)
	end
end

DescribeFunction("createRenderCounter", function()
	-- upvalues: ItFunction (copy), setup (copy), ExpectFunction (copy)
	ItFunction("counts the mount and no draw when the memoized parent skips", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(false)
		ExpectFunction(SetupResult.mounted()).toEqual({ ["Page-1"] = "Page" })
		ExpectFunction(SetupResult.renders("Page-1")).toBe(1)
		SetupResult2()
		ExpectFunction(SetupResult.renders("Page-1")).toBe(1)
	end)
	ItFunction("counts a draw when the parent passes a fresh table (seeded failure)", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, SetupResult2 = setup(true)
		SetupResult2()
		ExpectFunction(SetupResult.renders("Page-1")).toBe(2)
	end)
	ItFunction("forgets an entry when it unmounts", function()
		-- upvalues: setup (upval), ExpectFunction (upval)
		local SetupResult, _, SetupResult3 = setup(false)
		SetupResult3(false)
		ExpectFunction(SetupResult.mounted()).toEqual({})
		ExpectFunction(SetupResult.renders("Page-1")).toBe(0)
		SetupResult3(true)
		ExpectFunction(SetupResult.renders("Page-1")).toBe(1)
	end)
end)