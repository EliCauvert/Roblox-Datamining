local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PlatformFlagsModule = require(Parent.PlatformFlags.PlatformFlags)
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local AwaitFontsPreloadedModule = require(Parent.Dev.LayoutCoreDev.awaitFontsPreloaded)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local RunLayoutFramesFunction = require(Parent.Dev.LayoutCoreDev.layoutSampler).runLayoutFrames
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local ActFunction = ReactTestingLibraryModule.act
local FFlagFoundationHeaderBarSlotSizing = PlatformFlagsModule.FFlagFoundationHeaderBarSlotSizing
local List = {}
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), List (copy)
	ReactTestingLibraryModule.cleanup()
	
	for _, value in List do
		value()
	end
	table.clear(List)
end)

local function box(Name, XOffset, List, p1)
	-- upvalues: TypedReactModule (copy)
	local config = {
		BackgroundTransparency = 0,
		Name = Name,
		Size = UDim2.fromOffset(XOffset, 20),
		BackgroundColor3 = Color3.new(1, 1, 1)
	}
	
	if List then
		for i, value in List do
			config[i] = value
		end
	end
	return TypedReactModule.createElement("Frame", config, p1)
end

local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)

local function _()
	-- upvalues: Callback (copy), AwaitFontsPreloadedModule (copy)
	local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(800, 600) })
	AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
end

local _ = function(Text, p2)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	return TypedReactModule.createElement(FoundationModule.Text, {
		TextWrapped = false,
		Text = Text,
		tag = if p2 then "shrink auto-xy text-heading-large content-emphasis" else "auto-xy text-heading-large content-emphasis",
		TextTruncate = Enum.TextTruncate.AtEnd
	})
end

local function probe(XOffset, p2, Names)
	-- upvalues: ReactTestingLibraryModule (copy), List (copy), FoundationModule (copy), TypedReactModule (copy), RunLayoutFramesFunction (copy), ActFunction (copy)
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Parent = game:GetService("CoreGui")
	local Frame = Instance.new("Frame")
	Frame.BackgroundTransparency = 1
	Frame.Size = UDim2.fromOffset(XOffset, 56)
	Frame.Parent = ScreenGui
	local Frame1 = Instance.new("Frame")
	Frame1.Size = UDim2.fromOffset(XOffset, 800)
	Frame1.Parent = ReactTestingLibraryModule.document
	table.insert(List, function()
		-- upvalues: Frame1 (copy), ScreenGui (copy)
		Frame1:Destroy()
		ScreenGui:Destroy()
	end)
	local HeaderBar = FoundationModule.HeaderBar
	local Element = TypedReactModule.createElement(FoundationModule.FoundationProvider, { overlayGui = Frame1 }, {
		Bar = TypedReactModule.createElement(HeaderBar.Root, {
			hasBackground = false,
			spatialLayer = FoundationModule.Enums.SpatialLayer.Base
		}, {
			Leading = if p2.leading then TypedReactModule.createElement(HeaderBar.Leading, nil, p2.leading) else nil,
			Content = if p2.content then TypedReactModule.createElement(HeaderBar.Content, nil, p2.content) else nil,
			Trailing = if p2.trailing then TypedReactModule.createElement(HeaderBar.Trailing, nil, p2.trailing) else nil
		})
	})
	local RenderResult = nil
	local RunLayoutFramesResult = RunLayoutFramesFunction(Frame, {
		step = function()
			-- upvalues: ActFunction (upval), RenderResult (ref), ReactTestingLibraryModule (upval), Element (copy), Frame (copy)
			ActFunction(function()
				-- upvalues: RenderResult (upval), ReactTestingLibraryModule (upval), Element (upval), Frame (upval)
				RenderResult = ReactTestingLibraryModule.render(Element, { container = Frame })
			end)
		end
	})
	
	local function read(Frame)
		-- upvalues: Names (copy), RenderResult (ref)
		local t = {}
		
		for _, name in Names do
			local v1 = nil
			
			for i, value in Frame.byInstance do
				if if name == "Title" then i == RenderResult.getByText("A very long centered page title that cannot fit") else i.Name == name then
					v1 = {
						x = math.round(value.rect.x),
						width = math.round(value.rect.width)
					}
				end
			end
			assert(v1 ~= nil, `{name} is not in the sampled frame`)
			t[name] = v1
		end
		return t
	end
	
	return {
		first = read(RunLayoutFramesResult.frames[1]),
		settled = read(RunLayoutFramesResult.settled)
	}
end

local _ = function(p3, p4)
	return p3[p4].width
end

local _ = function(p3, p4, p5): boolean
	return p3[p5].x < p3[p4].x + p3[p4].width
end

DescribeFunction("Foundation HeaderBar children, first frame against settled", function()
	-- upvalues: DescribeFunction (copy), probe (copy), box (copy), TypedReactModule (copy), ItFunction (copy), FFlagFoundationHeaderBarSlotSizing (copy), ExpectFunction (copy), Callback (copy), AwaitFontsPreloadedModule (copy), FoundationModule (copy)
	DescribeFunction("(a) a Fill child with min and max in Content", function()
		-- upvalues: probe (upval), box (upval), TypedReactModule (upval), ItFunction (upval), FFlagFoundationHeaderBarSlotSizing (upval), ExpectFunction (upval)
		local function fill(XOffset)
			-- upvalues: probe (upval), box (upval), TypedReactModule (upval)
			return (probe(XOffset, {
				leading = box("Lead", 40),
				content = box("Fill", 0, nil, {
					Flex = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
					Limit = TypedReactModule.createElement("UISizeConstraint", {
						MinSize = Vector2.new(120, 0),
						MaxSize = Vector2.new(300, 1e999)
					})
				}),
				trailing = box("Trail", 40)
			}, { "Fill" }))
		end
		
		ItFunction("off: takes its min at every width (Content is auto-x), the same on the first frame", function()
			-- upvalues: FFlagFoundationHeaderBarSlotSizing (upval), fill (copy), ExpectFunction (upval)
			if FFlagFoundationHeaderBarSlotSizing then return end
			for _, value in { 800, 400, 240 } do
				local FillResult = fill(value)
				ExpectFunction({ value, FillResult.first.Fill.width }).toEqual({ value, 120 })
				ExpectFunction(FillResult.first).toEqual(FillResult.settled)
			end
		end)
		ItFunction("on: fills the room beside the measured slots, but the first frame is not the settled one below 800", function()
			-- upvalues: FFlagFoundationHeaderBarSlotSizing (upval), fill (copy), ExpectFunction (upval)
			if FFlagFoundationHeaderBarSlotSizing then
				local FillResult = fill(800)
				ExpectFunction(FillResult.first.Fill.width).toBe(300)
				ExpectFunction(FillResult.first).toEqual(FillResult.settled)
				local FillResult1 = fill(400)
				ExpectFunction({
					FillResult1.first.Fill.width,
					FillResult1.settled.Fill.width
				}).toEqual({ 300, 280 })
				local FillResult2 = fill(240)
				ExpectFunction({
					FillResult2.first.Fill.width,
					FillResult2.settled.Fill.width
				}).toEqual({ 216, 120 })
				
				return
			end
		end)
	end)
	DescribeFunction("(b) a Trailing child shrinking to a floor beside a Leading of fixed children", function()
		-- upvalues: probe (upval), TypedReactModule (upval), box (upval), ItFunction (upval), FFlagFoundationHeaderBarSlotSizing (upval), ExpectFunction (upval)
		local function trailingShrinks(XOffset)
			-- upvalues: probe (upval), TypedReactModule (upval), box (upval)
			return (probe(XOffset, {
				leading = TypedReactModule.createElement(TypedReactModule.Fragment, nil, box("L1", 120, { LayoutOrder = 1 }), box("L2", 100, { LayoutOrder = 2 })),
				trailing = TypedReactModule.createElement(TypedReactModule.Fragment, nil, box("T1", 60, { LayoutOrder = 1 }), box("T2", 150, { LayoutOrder = 2 }, {
					Flex = TypedReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Shrink }),
					Limit = TypedReactModule.createElement("UISizeConstraint", { MinSize = Vector2.new(50, 0) })
				}))
			}, { "L1", "L2", "T1", "T2" }))
		end
		
		ItFunction("off: shrinks to the floor by the Trailing slot's own share, overlapping Leading from 450 down", function()
			-- upvalues: FFlagFoundationHeaderBarSlotSizing (upval), trailingShrinks (copy), ExpectFunction (upval)
			if FFlagFoundationHeaderBarSlotSizing then return end
			for i, value in {
				[600] = 150,
				[450] = 141,
				[340] = 86,
				[280] = 56,
				[220] = 50
			} do
				local TrailingShrinksResult = trailingShrinks(i)
				ExpectFunction({ i, TrailingShrinksResult.first.T2.width }).toEqual({ i, value })
				ExpectFunction(TrailingShrinksResult.first.L2.width).toBe(100)
				ExpectFunction(TrailingShrinksResult.first).toEqual(TrailingShrinksResult.settled)
				local First = TrailingShrinksResult.first
				ExpectFunction({ i, First.T1.x < First.L2.x + First.L2.width }).toEqual({ i, i < 600 })
			end
		end)
		ItFunction("on: does not shrink until the row itself is exceeded, so Trailing overlaps Leading from 450 down", function()
			-- upvalues: FFlagFoundationHeaderBarSlotSizing (upval), trailingShrinks (copy), ExpectFunction (upval)
			if not FFlagFoundationHeaderBarSlotSizing then return end
			for i, value in {
				[600] = 150,
				[450] = 150,
				[340] = 150,
				[280] = 150,
				[220] = 128
			} do
				local TrailingShrinksResult = trailingShrinks(i)
				ExpectFunction({ i, TrailingShrinksResult.first.T2.width }).toEqual({ i, value })
				ExpectFunction(TrailingShrinksResult.first).toEqual(TrailingShrinksResult.settled)
				local First = TrailingShrinksResult.first
				ExpectFunction({ i, First.T1.x < First.L2.x + First.L2.width }).toEqual({ i, i < 600 })
			end
		end)
	end)
	DescribeFunction("(c) a centered title with no cap", function()
		-- upvalues: Callback (upval), AwaitFontsPreloadedModule (upval), probe (upval), box (upval), TypedReactModule (upval), FoundationModule (upval), ItFunction (upval), FFlagFoundationHeaderBarSlotSizing (upval), ExpectFunction (upval)
		local function centered(XOffset, p3)
			-- upvalues: Callback (upval), AwaitFontsPreloadedModule (upval), probe (upval), box (upval), TypedReactModule (upval), FoundationModule (upval)
			local CallbackResult, CallbackResult2 = Callback({ viewport = Vector2.new(800, 600) })
			AwaitFontsPreloadedModule(CallbackResult2, CallbackResult)
			
			return (probe(XOffset, {
				leading = box("Lead", 40),
				content = TypedReactModule.createElement(FoundationModule.Text, {
					Text = "A very long centered page title that cannot fit",
					TextWrapped = false,
					tag = if p3 then "shrink auto-xy text-heading-large content-emphasis" else "auto-xy text-heading-large content-emphasis",
					TextTruncate = Enum.TextTruncate.AtEnd
				}),
				trailing = TypedReactModule.createElement(TypedReactModule.Fragment, nil, box("T1", 40, { LayoutOrder = 1 }), box("T2", 40, { LayoutOrder = 2 }))
			}, { "Title", "T1" }))
		end
		
		ItFunction("off: ellipsizes to Content's width, not clear of Trailing, the same on the first frame", function()
			-- upvalues: FFlagFoundationHeaderBarSlotSizing (upval), centered (copy), ExpectFunction (upval)
			if FFlagFoundationHeaderBarSlotSizing then return end
			for i, value in {
				[700] = { 620, 620 },
				[400] = { 304, 304 },
				[300] = { 176, 176 }
			} do
				for i1, value1 in { false, true } do
					local CenteredResult = centered(i, value1)
					ExpectFunction({ i, value1, CenteredResult.first.Title.width }).toEqual({ i, value1, value[i1] })
					ExpectFunction(CenteredResult.first).toEqual(CenteredResult.settled)
					local First = CenteredResult.first
					ExpectFunction({
						i,
						value1,
						First.T1.x < First.Title.x + First.Title.width
					}).toEqual({ i, value1, true })
				end
			end
		end)
		ItFunction("on: ends clear of Trailing once the sides are measured, and the first frame is not that", function()
			-- upvalues: FFlagFoundationHeaderBarSlotSizing (upval), centered (copy), ExpectFunction (upval)
			if not FFlagFoundationHeaderBarSlotSizing then return end
			for i, value in {
				[700] = { 505, 486 },
				[400] = { 177, 177 },
				[300] = { 111, 92 }
			} do
				for i1, value1 in { false, true } do
					local CenteredResult = centered(i, value1)
					ExpectFunction({ i, value1, CenteredResult.settled.Title.width }).toEqual({ i, value1, value[i1] })
					local Settled = CenteredResult.settled
					ExpectFunction({
						i,
						value1,
						Settled.T1.x < Settled.Title.x + Settled.Title.width
					}).toEqual({ i, value1, false })
					local First = CenteredResult.first
					ExpectFunction({
						i,
						value1,
						First.T1.x < First.Title.x + First.Title.width
					}).toEqual({ i, value1, true })
					ExpectFunction(CenteredResult.first.Title.width).never.toBe(CenteredResult.settled.Title.width)
				end
			end
		end)
	end)
end)