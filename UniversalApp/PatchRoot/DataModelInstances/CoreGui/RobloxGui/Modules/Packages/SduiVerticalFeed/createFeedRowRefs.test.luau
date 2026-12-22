local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local CreateFeedRowRefsModule = require(script.Parent.createFeedRowRefs)

local function definitionOf(Key, p1)
	local config = { key = Key }
	local P1 = p1 or {}
	for i, value in P1 do
		config[i] = value
	end
	return config
end

local function createHost()
	local Callback = nil
	local Callback1 = nil
	
	return {
		whileAttached = function(p2)
			-- upvalues: Callback (ref)
			Callback = p2
		end,
		attach = function()
			-- upvalues: Callback (ref), Callback1 (ref)
			Callback({
				onDispose = function(p2)
					-- upvalues: Callback1 (upval)
					Callback1 = p2
				end
			})
		end,
		detach = function()
			-- upvalues: Callback1 (ref)
			Callback1()
		end
	}
end

DescribeFunction("createFeedRowRefs", function()
	-- upvalues: ItFunction (copy), createHost (copy), CreateFeedRowRefsModule (copy), Jest (copy), definitionOf (copy), ExpectFunction (copy), CountNodesModule (copy)
	ItFunction("SHOULD report the frame and set the focus ref only while the feed is attached", function()
		-- upvalues: createHost (upval), CreateFeedRowRefsModule (upval), Jest (upval), definitionOf (upval), ExpectFunction (upval)
		local Host = createHost()
		local FnResult = Jest.fn()
		local DefaultFocusRef = { current = nil }
		local Frame = Instance.new("Frame")
		CreateFeedRowRefsModule(Host).refOf(definitionOf("a", { onFrame = FnResult, defaultFocusRef = DefaultFocusRef }), false)(Frame)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		Host.attach()
		ExpectFunction(FnResult).toHaveBeenCalledWith(Frame, true)
		ExpectFunction(DefaultFocusRef.current).toBe(Frame)
		Host.detach()
		ExpectFunction(FnResult).toHaveBeenCalledWith(Frame, false)
		ExpectFunction(DefaultFocusRef.current).toBe(nil)
	end)
	ItFunction("SHOULD release the frame on unmount and give a List item no focus duty", function()
		-- upvalues: createHost (upval), CreateFeedRowRefsModule (upval), Jest (upval), definitionOf (upval), ExpectFunction (upval)
		local Host = createHost()
		local FeedRowRefsModule = CreateFeedRowRefsModule(Host)
		Host.attach()
		local FnResult = Jest.fn()
		local DefaultFocusRef = { current = nil }
		local RefOfResult: (any) -> () = FeedRowRefsModule.refOf(definitionOf("a", { onFrame = FnResult, defaultFocusRef = DefaultFocusRef }), true)
		local Frame = Instance.new("Frame")
		RefOfResult(Frame)
		ExpectFunction(FnResult).toHaveBeenCalledWith(Frame, true)
		ExpectFunction(DefaultFocusRef.current).toBe(nil)
		RefOfResult(nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith(Frame, false)
	end)
	ItFunction("SHOULD reuse a ref while its duties are unchanged and replace it when the focus ref moves", function()
		-- upvalues: CreateFeedRowRefsModule (upval), createHost (upval), definitionOf (upval), ExpectFunction (upval)
		local FeedRowRefsModule = CreateFeedRowRefsModule((createHost()))
		local DefaultFocusRef = { current = nil }
		local RefOfResult = FeedRowRefsModule.refOf(definitionOf("a", { defaultFocusRef = DefaultFocusRef }), false)
		ExpectFunction(FeedRowRefsModule.refOf(definitionOf("a", { defaultFocusRef = DefaultFocusRef }), false)).toBe(RefOfResult)
		ExpectFunction(FeedRowRefsModule.refOf(definitionOf("a", { defaultFocusRef = { current = nil } }), false)).never.toBe(RefOfResult)
	end)
	ItFunction("SHOULD cost no reactive node per item (lua-apps' SduiFeedItem: no ViewModel, no computed)", function()
		-- upvalues: createHost (upval), CreateFeedRowRefsModule (upval), CountNodesModule (upval), definitionOf (upval), ExpectFunction (upval)
		local function cost(p2)
			-- upvalues: createHost (upval), CreateFeedRowRefsModule (upval), CountNodesModule (upval), definitionOf (upval)
			local FeedRowRefsModule = CreateFeedRowRefsModule((createHost()))
			
			return CountNodesModule(function()
				-- upvalues: p2 (copy), FeedRowRefsModule (copy), definitionOf (upval)
				for i = 1, p2 do
					FeedRowRefsModule.refOf(definitionOf(`row{i}`), false)(Instance.new("Frame"))
				end
			end)
		end
		
		ExpectFunction(cost(1)).toEqual({ signals = 0, computeds = 0, effects = 0 })
		ExpectFunction(cost(8)).toEqual({ signals = 0, computeds = 0, effects = 0 })
	end)
end)