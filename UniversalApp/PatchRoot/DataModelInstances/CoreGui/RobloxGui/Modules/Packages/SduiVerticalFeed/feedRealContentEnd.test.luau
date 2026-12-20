local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local FeedRealContentEndModule = require(script.Parent.feedRealContentEnd)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function createFrames(Y)
	local BindableEvent = Instance.new("BindableEvent")
	
	local function _(p1)
		-- upvalues: BindableEvent (copy)
		function p1:GetPropertyChangedSignal(_)
			-- upvalues: BindableEvent (upval)
			return BindableEvent.Event
		end
		
		return p1
	end
	
	return {
		AbsolutePosition = Vector2.new(0, Y),
		GetPropertyChangedSignal = function(_, _)
			-- upvalues: BindableEvent (copy)
			return BindableEvent.Event
		end
	}, {
		AbsolutePosition = Vector2.zero,
		CanvasPosition = Vector2.zero,
		GetPropertyChangedSignal = function(_, _)
			-- upvalues: BindableEvent (copy)
			return BindableEvent.Event
		end
	}
end

local function createEnd(p1)
	-- upvalues: createFrames (copy), SignalsModule (copy), FeedRealContentEndModule (copy)
	local Frames, Frames2 = createFrames(300)
	local Signal, Signal2 = SignalsModule.createSignal(p1)
	
	return FeedRealContentEndModule({
		scope = {
			effect = function(p2)
				-- upvalues: SignalsModule (upval)
				return SignalsModule.createEffect(p2)
			end
		}
	}, function()
		-- upvalues: Frames2 (copy)
		return Frames2
	end, function(p2)
		-- upvalues: Signal (copy)
		return Signal(p2)
	end), Frames, Signal2
end

DescribeFunction("feedRealContentEnd", function()
	-- upvalues: ItFunction (copy), createEnd (copy), ExpectFunction (copy)
	ItFunction("SHOULD keep the last measured end while the marker frame is between mounts and a placeholder still trails", function()
		-- upvalues: createEnd (upval), ExpectFunction (upval)
		local End, End2 = createEnd(true)
		End.onTrailingPlaceholderFrame(End2, true)
		ExpectFunction(End.getRealContentEnd(false)).toBe(300)
		End.onTrailingPlaceholderFrame(End2, false)
		ExpectFunction(End.getRealContentEnd(false)).toBe(300)
	end)
	ItFunction("SHOULD clear the end when the marker frame goes and no placeholder trails", function()
		-- upvalues: createEnd (upval), ExpectFunction (upval)
		local End, End2 = createEnd(false)
		End.onTrailingPlaceholderFrame(End2, true)
		ExpectFunction(End.getRealContentEnd(false)).toBe(300)
		End.onTrailingPlaceholderFrame(End2, false)
		ExpectFunction(End.getRealContentEnd(false)).toBeNil()
	end)
end)