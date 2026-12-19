local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntimeDev").Parent.Parent.Dev.JestGlobals)
local ComponentStoryModule = require(script.Parent.componentStory)
local ConstantGetterModule = require(script.Parent.Parent.constantGetter)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function sample()
	-- upvalues: ConstantGetterModule (copy)
	return { title = ConstantGetterModule("Song") }
end

DescribeFunction("componentStory", function()
	-- upvalues: ItFunction (copy), ComponentStoryModule (copy), sample (copy), ExpectFunction (copy)
	ItFunction("passes the slots the story supplies through apply", function()
		-- upvalues: ComponentStoryModule (upval), sample (upval), ExpectFunction (upval)
		local Slotted = ComponentStoryModule({
			name = "Slotted",
			summary = "A story with slots",
			sample = sample,
			slots = function()
				return { shell = "the shell" }
			end
		})
		ExpectFunction(Slotted.apply(nil).slots.shell).toBe("the shell")
		ExpectFunction(Slotted.apply(nil).viewModel.title(false)).toBe("Song")
	end)
	ItFunction("gives a story with no slots an empty table", function()
		-- upvalues: ComponentStoryModule (upval), sample (upval), ExpectFunction (upval)
		local ApplyResult = ComponentStoryModule({
			name = "Plain",
			summary = "A story without slots",
			sample = sample
		}).apply(nil)
		ExpectFunction(ApplyResult.slots).toEqual({})
		ExpectFunction(ApplyResult.viewModel.title(false)).toBe("Song")
	end)
	ItFunction("calls a function slots option once, at the first apply, and passes its result", function()
		-- upvalues: ComponentStoryModule (upval), sample (upval), ExpectFunction (upval)
		local Count = 0
		local Lazy = ComponentStoryModule({
			name = "Lazy",
			summary = "A story whose slots are built at mount",
			sample = sample,
			slots = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return { shell = "built late" }
			end
		})
		ExpectFunction(Count).toBe(0)
		ExpectFunction(Lazy.apply(nil).slots.shell).toBe("built late")
		ExpectFunction(Lazy.apply(nil).slots.shell).toBe("built late")
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("disposes what a function slots option registered, once, and builds again after", function()
		-- upvalues: ComponentStoryModule (upval), sample (upval), ExpectFunction (upval)
		local Count = 0
		local Count1 = 0
		local Owned = ComponentStoryModule({
			name = "Owned",
			summary = "A story whose slots own something",
			sample = sample,
			slots = function(Callback: (any) -> ())
				-- upvalues: Count (ref), Count1 (ref)
				Count += 1
				Callback(function()
					-- upvalues: Count1 (upval)
					Count1 += 1
				end)
				
				return { shell = "owned" }
			end
		})
		Owned.apply(nil)
		Owned.dispose()
		Owned.dispose()
		ExpectFunction(Count1).toBe(1)
		Owned.apply(nil)
		ExpectFunction(Count).toBe(2)
	end)
end)