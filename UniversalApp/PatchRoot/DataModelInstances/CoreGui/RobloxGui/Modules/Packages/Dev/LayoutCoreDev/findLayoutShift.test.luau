local JestGlobalsModule = require(script:FindFirstAncestor("LayoutCoreDev").Parent.Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local FindLayoutShiftModule = require(script.Parent.findLayoutShift)
local List = {}
AfterEachFunction(function()
	-- upvalues: List (copy)
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function _(Parent, Name, Size, p1)
	local Frame = Instance.new("Frame")
	Frame.Name = Name
	Frame.Size = Size
	Frame.Position = p1 or UDim2.new()
	Frame.Parent = Parent
	
	return Frame
end

local function mountRoot(XOffset)
	-- upvalues: List (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	table.insert(List, function()
		-- upvalues: ScreenGui (copy)
		ScreenGui:Destroy()
	end)
	local Root = Instance.new("Frame")
	Root.Name = "Root"
	Root.Size = UDim2.fromOffset(XOffset, 300)
	Root.Parent = ScreenGui
	
	return Root
end

local _ = function(p1)
	-- upvalues: mountRoot (copy)
	return function(p2)
		-- upvalues: mountRoot (upval), p1 (copy)
		local Frame = mountRoot(p2)
		local _UDim2, UDim22 = UDim2.fromOffset(p1(p2), 50)
		local Box = Instance.new("Frame")
		Box.Name = "Box"
		Box.Size = _UDim2
		Box.Position = UDim22 or UDim2.new()
		Box.Parent = Frame
		Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
			-- upvalues: Box (copy), Frame (copy)
			Box.Size = UDim2.fromOffset(Frame.AbsoluteSize.X / 2, 50)
		end)
		
		return Frame
	end
end

DescribeFunction("findLayoutShift", function()
	-- upvalues: ItFunction (copy), FindLayoutShiftModule (copy), mountRoot (copy), ExpectFunction (copy), DescribeFunction (copy)
	ItFunction("reports a component that corrects its seed from its measure", function()
		-- upvalues: FindLayoutShiftModule (upval), mountRoot (upval), ExpectFunction (upval)
		local function v14(): number
			return 100
		end
		
		ExpectFunction((FindLayoutShiftModule(function(p1)
			-- upvalues: mountRoot (upval), v14 (copy)
			local Frame = mountRoot(p1)
			local _UDim2, UDim22 = UDim2.fromOffset(v14(p1), 50)
			local Box = Instance.new("Frame")
			Box.Name = "Box"
			Box.Size = _UDim2
			Box.Position = UDim22 or UDim2.new()
			Box.Parent = Frame
			Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: Box (copy), Frame (copy)
				Box.Size = UDim2.fromOffset(Frame.AbsoluteSize.X / 2, 50)
			end)
			
			return Frame
		end, { isGated = false, widths = { 500, 1200 } }))).toEqual({
			ExpectFunction.objectContaining({
				width = 500,
				state = "mounted",
				frame = "frame 1",
				kind = "moved",
				path = "/Box",
				rect = Rect.new(0, 0, 100, 50),
				settledRect = Rect.new(0, 0, 250, 50)
			}),
			ExpectFunction.objectContaining({
				width = 1200,
				frame = "frame 1",
				kind = "moved",
				path = "/Box"
			})
		})
	end)
	ItFunction("does not report a component seeded with the measured width", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), mountRoot (upval)
		local function v15(p1: number): number
			return p1 / 2
		end
		
		ExpectFunction(FindLayoutShiftModule(function(p1)
			-- upvalues: mountRoot (upval), v15 (copy)
			local Frame = mountRoot(p1)
			local _UDim2, UDim22 = UDim2.fromOffset(v15(p1), 50)
			local Box = Instance.new("Frame")
			Box.Name = "Box"
			Box.Size = _UDim2
			Box.Position = UDim22 or UDim2.new()
			Box.Parent = Frame
			Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: Box (copy), Frame (copy)
				Box.Size = UDim2.fromOffset(Frame.AbsoluteSize.X / 2, 50)
			end)
			
			return Frame
		end, { isGated = false, widths = { 500, 1200 } })).toEqual({})
	end)
	ItFunction("does not report a correction the step waits out: the mount's first measure lands before the root is shown", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), mountRoot (upval)
		local function v16(): number
			return 100
		end
		
		ExpectFunction(FindLayoutShiftModule(function(p1)
			-- upvalues: mountRoot (upval), v16 (copy)
			local Frame = mountRoot(p1)
			local _UDim2, UDim22 = UDim2.fromOffset(v16(p1), 50)
			local Box = Instance.new("Frame")
			Box.Name = "Box"
			Box.Size = _UDim2
			Box.Position = UDim22 or UDim2.new()
			Box.Parent = Frame
			Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: Box (copy), Frame (copy)
				Box.Size = UDim2.fromOffset(Frame.AbsoluteSize.X / 2, 50)
			end)
			
			return Frame
		end, { widths = { 500 } })).toEqual({})
	end)
	ItFunction("does not report a height corrected from its measure while the step holds the root back", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), mountRoot (upval)
		ExpectFunction(FindLayoutShiftModule(function(p1)
			-- upvalues: mountRoot (upval)
			local MountRootResult = mountRoot(p1)
			local _UDim2, UDim22 = UDim2.fromOffset(100, 20)
			local Box = Instance.new("Frame")
			Box.Name = "Box"
			Box.Size = _UDim2
			Box.Position = UDim22 or UDim2.new()
			Box.Parent = MountRootResult
			MountRootResult:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
				-- upvalues: Box (copy)
				Box.Size = UDim2.fromOffset(100, 50)
			end)
			
			return MountRootResult
		end, { widths = { 500 } })).toEqual({})
	end)
	
	local function mountPage(p1)
		-- upvalues: mountRoot (upval)
		local MountRootResult = mountRoot(500)
		local ListLayout = Instance.new("UIListLayout")
		ListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
		ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
		ListLayout.Parent = MountRootResult
		local _UDim2, UDim22 = UDim2.new(1, 0, 0, 40)
		local Header = Instance.new("Frame")
		Header.Name = "Header"
		Header.Size = _UDim2
		Header.Position = UDim22 or UDim2.new()
		Header.Parent = MountRootResult
		local _UDim2_1, UDim22_1 = UDim2.new(1, 0, 0, 20)
		local Body = Instance.new("Frame")
		Body.Name = "Body"
		Body.Size = _UDim2_1
		Body.Position = UDim22_1 or UDim2.new()
		Body.Parent = MountRootResult
		
		if p1 then
			local _UDim2_2, UDim22_2 = UDim2.new(1, 0, 0, 30)
			local Footer = Instance.new("Frame")
			Footer.Name = "Footer"
			Footer.Size = _UDim2_2
			Footer.Position = UDim22_2 or UDim2.new()
			Footer.Parent = MountRootResult
		end
		return MountRootResult, { Body }
	end
	
	ItFunction("does not report a placeholder replaced by content that only grows downward", function()
		-- upvalues: ExpectFunction (upval), FindLayoutShiftModule (upval), mountPage (copy)
		local v1 = nil
		ExpectFunction(FindLayoutShiftModule(function()
			-- upvalues: mountPage (upval), v1 (ref)
			local MountPageResult, MountPageResult2 = mountPage(false)
			v1 = MountPageResult2[1]
			
			return MountPageResult
		end, {
			widths = { 500 },
			states = {
				{
					name = "content",
					apply = function()
						-- upvalues: v1 (ref)
						v1.Size = UDim2.new(1, 0, 0, 200)
					end
				}
			}
		})).toEqual({})
	end)
	ItFunction("reports content that pushes a sibling that was already drawn", function()
		-- upvalues: FindLayoutShiftModule (upval), mountPage (copy), ExpectFunction (upval)
		local v1 = nil
		ExpectFunction((FindLayoutShiftModule(function()
			-- upvalues: mountPage (upval), v1 (ref)
			local MountPageResult, MountPageResult2 = mountPage(true)
			v1 = MountPageResult2[1]
			
			return MountPageResult
		end, {
			widths = { 500 },
			states = {
				{
					name = "content",
					apply = function()
						-- upvalues: v1 (ref)
						v1.Size = UDim2.new(1, 0, 0, 200)
					end
				}
			}
		}))).toEqual({
			ExpectFunction.objectContaining({
				state = "content",
				frame = "settled",
				kind = "moved",
				path = "/Footer",
				rect = Rect.new(0, 60, 500, 90),
				settledRect = Rect.new(0, 240, 500, 270)
			})
		})
	end)
	DescribeFunction("a state's cause", function()
		-- upvalues: mountRoot (upval), FindLayoutShiftModule (upval), ItFunction (upval), ExpectFunction (upval)
		local function mountFooterPage(p1)
			-- upvalues: mountRoot (upval)
			local MountRootResult = mountRoot(p1)
			local _UDim2, UDim22 = UDim2.new(1, 0, 0, 60)
			local Body = Instance.new("Frame")
			Body.Name = "Body"
			Body.Size = _UDim2
			Body.Position = UDim22 or UDim2.new()
			Body.Parent = MountRootResult
			local _UDim2_1 = UDim2.fromOffset(0, 60)
			local Footer = Instance.new("Frame")
			Footer.Name = "Footer"
			Footer.Size = UDim2.new(1, 0, 0, 30)
			Footer.Position = _UDim2_1 or UDim2.new()
			Footer.Parent = MountRootResult
			
			return MountRootResult
		end
		
		local function run(Cause, Callback, Component)
			-- upvalues: FindLayoutShiftModule (upval), mountFooterPage (copy)
			local v1 = nil
			
			return FindLayoutShiftModule(function(p1)
				-- upvalues: v1 (ref), mountFooterPage (upval)
				v1 = mountFooterPage(p1)
				
				return v1
			end, {
				widths = { 500 },
				component = Component,
				states = {
					{
						name = "choose",
						cause = Cause,
						apply = function()
							-- upvalues: Callback (copy), v1 (ref)
							Callback(v1)
						end
					}
				}
			})
		end
		
		local function pushFooter(Object)
			Object:FindFirstChild("Footer").Position = UDim2.fromOffset(0, 240)
		end
		
		ItFunction("skips the comparison with the previous settled frame for a declared user action", function()
			-- upvalues: ExpectFunction (upval), run (copy), pushFooter (copy)
			ExpectFunction(run("userAction: the footer follows the selection", pushFooter)).toEqual({})
		end)
		ItFunction("still reports the same change in a state without a cause", function()
			-- upvalues: ExpectFunction (upval), run (copy), pushFooter (copy)
			ExpectFunction(#run(nil, pushFooter)).toBe(1)
		end)
		ItFunction("still reports a frame of the state that differs from its settled frame", function()
			-- upvalues: run (copy), ExpectFunction (upval)
			ExpectFunction(#run("userAction: the footer follows the selection", function(Object)
				local Footer = Object:FindFirstChild("Footer")
				Footer.Position = UDim2.fromOffset(0, 240)
				local Connection = nil
				Connection = Footer:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
					-- upvalues: Connection (ref), Footer (copy)
					if Connection ~= nil then
						Connection:Disconnect()
					end
					Footer.Position = UDim2.fromOffset(0, 120)
				end)
			end) > 0).toBe(true)
		end)
		ItFunction("skips the comparison for the one allowed shift, the AI overview's", function()
			-- upvalues: ExpectFunction (upval), run (copy), pushFooter (copy)
			ExpectFunction(run("aiOverviewReservedHeight: AI overview content arrives", pushFooter, "AiOverview")).toEqual({})
		end)
		ItFunction("rejects an aiOverviewReservedHeight cause for another component or with no reason", function()
			-- upvalues: ExpectFunction (upval), run (copy), pushFooter (copy)
			ExpectFunction(function()
				-- upvalues: run (upval), pushFooter (upval)
				run("aiOverviewReservedHeight: other component", pushFooter)
			end).toThrow()
			ExpectFunction(function()
				-- upvalues: run (upval), pushFooter (upval)
				run("aiOverviewReservedHeight: other component", pushFooter, "Other")
			end).toThrow()
			ExpectFunction(function()
				-- upvalues: run (upval), pushFooter (upval)
				run("aiOverviewReservedHeight:", pushFooter, "AiOverview")
			end).toThrow()
		end)
		ItFunction("rejects a cause that is empty or not a userAction", function()
			-- upvalues: ExpectFunction (upval), run (copy), pushFooter (copy)
			ExpectFunction(function()
				-- upvalues: run (upval), pushFooter (upval)
				run("userAction:", pushFooter)
			end).toThrow()
			ExpectFunction(function()
				-- upvalues: run (upval), pushFooter (upval)
				run("it moves", pushFooter)
			end).toThrow()
		end)
	end)
end)