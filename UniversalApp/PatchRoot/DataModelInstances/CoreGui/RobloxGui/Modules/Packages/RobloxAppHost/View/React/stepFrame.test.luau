local Parent = script:FindFirstAncestor("RobloxAppHost").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local CreateStepFrameModule = require(Parent.Dev.HostDev.createStepFrame)
local WaitUntilModule = require(Parent.Dev.HostDev.waitUntil)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
JestGlobalsModule.afterEach(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function Row()
	-- upvalues: TypedReactModule (copy)
	local UseStateResult, UseStateResult2 = TypedReactModule.useState(false)
	TypedReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(true)
	end, {})
	
	return TypedReactModule.createElement("TextLabel", {
		Text = if UseStateResult then "effect ran" else "mounted"
	})
end

local function mountLaterRow()
	-- upvalues: TypedReactModule (copy), Row (copy), ReactTestingLibraryModule (copy)
	local function v10(_) end
	
	local RenderResult = ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
		-- upvalues: TypedReactModule (upval), v10 (ref), Row (upval)
		local UseStateResult, UseStateResult2 = TypedReactModule.useState(false)
		v10 = UseStateResult2
		
		return TypedReactModule.createElement("Frame", nil, if UseStateResult then TypedReactModule.createElement(Row) else nil)
	end))
	v10(true)
	
	return RenderResult
end

ItFunction("flushes a later mount's passive effect on the step frames", function()
	-- upvalues: CreateStepFrameModule (copy), ReactTestingLibraryModule (copy), mountLaterRow (copy), WaitUntilModule (copy), ExpectFunction (copy)
	local StepFrameModule = CreateStepFrameModule(ReactTestingLibraryModule.act)
	local MountLaterRowResult = mountLaterRow()
	WaitUntilModule(function(): boolean
		-- upvalues: MountLaterRowResult (copy)
		return MountLaterRowResult.queryByText("effect ran") ~= nil
	end, "the later mount's passive effect flushed", 3, StepFrameModule)
	ExpectFunction(MountLaterRowResult.queryByText("effect ran")).never.toBeNil()
end)