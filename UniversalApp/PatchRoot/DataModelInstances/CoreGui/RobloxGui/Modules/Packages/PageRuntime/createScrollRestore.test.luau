local JestGlobalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Dev.JestGlobals)
local CreateScrollRestoreModule = require(script.Parent.createScrollRestore)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
JestGlobalsModule.describe("createScrollRestore unsized round", function()
	-- upvalues: ItFunction (copy), CreateScrollRestoreModule (copy), ExpectFunction (copy)
	ItFunction("writes the offset, ignores the zero while unsized, and re-applies and reports it at the first window size", function()
		-- upvalues: CreateScrollRestoreModule (upval), ExpectFunction (upval)
		local Callback: () -> () = nil
		local config = {
			AbsoluteWindowSize = Vector2.zero,
			CanvasSize = UDim2.fromOffset(5000, 100),
			CanvasPosition = Vector2.zero,
			GetPropertyChangedSignal = function()
				-- upvalues: Callback (ref)
				return {
					Connect = function(_, p1)
						-- upvalues: Callback (upval)
						Callback = p1
						
						return { Disconnect = function() end }
					end
				}
			end
		}
		local self = setmetatable({}, {
			__index = config,
			__newindex = function(_, Key, p1)
				-- upvalues: config (copy)
				config[Key] = p1
			end
		})
		local List = {}
		local ScrollRestoreModule = CreateScrollRestoreModule({
			getOffset = function(): number
				return 120
			end,
			onScroll = function(ScrollFrame)
				-- upvalues: List (copy)
				table.insert(List, ScrollFrame.CanvasPosition.X)
			end
		})
		ScrollRestoreModule.attach(self)
		ExpectFunction(self.CanvasPosition.X).toBe(120)
		self.CanvasPosition = Vector2.zero
		ScrollRestoreModule.onCanvasPositionChanged(self)
		ExpectFunction(#List).toBe(0)
		ExpectFunction(Callback).never.toBeNil()
		config.AbsoluteWindowSize = Vector2.new(500, 100)
		Callback()
		ExpectFunction(self.CanvasPosition.X).toBe(120)
		ExpectFunction(List).toEqual({ 120 })
	end)
end)