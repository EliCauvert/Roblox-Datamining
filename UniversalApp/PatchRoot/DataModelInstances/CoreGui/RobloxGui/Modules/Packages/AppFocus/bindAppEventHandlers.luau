local SignalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Signals)
local OnReleaseUnlessTypingModule = require(script.Parent.onReleaseUnlessTyping)

local function _(ScrollingFrame)
	return if ScrollingFrame == nil then nil elseif ScrollingFrame:IsA("ScrollingFrame") then ScrollingFrame else ScrollingFrame:FindFirstAncestorWhichIsA("ScrollingFrame")
end

local _ = function(ScrollFrame, Y: number)
	local YDelta = ScrollFrame.AbsoluteCanvasSize.Y - ScrollFrame.AbsoluteWindowSize.Y
	
	if Y > 0 and YDelta - 350 <= ScrollFrame.CanvasPosition.Y then
		ScrollFrame.CanvasPosition = Vector2.new(0, YDelta)
		
		return
	end
	if Y < 0 and ScrollFrame.CanvasPosition.Y <= 350 then
		ScrollFrame.CanvasPosition = Vector2.new(0, 0)
		
		return
	else
		ScrollFrame.CanvasPosition += Vector2.new(0, Y)
	end
end

return function(p1)
	-- upvalues: SignalsModule (copy), OnReleaseUnlessTypingModule (copy)
	local Service = p1.manager.service
	local Root = p1.root
	local GetTextBoxFocused = p1.manager.typingGate.getTextBoxFocused
	local T = {}
	local v1 = nil
	local ScrollingFrame = nil
	
	local function _()
		-- upvalues: T (ref), Service (copy), Root (copy)
		if next(T) ~= nil then
			Service:deregisterEventHandlers(Root, T)
			T = {}
		end
	end
	
	local Effect = SignalsModule.createEffect(function(p2)
		-- upvalues: p1 (copy), T (ref), v1 (ref), ScrollingFrame (ref), Service (copy), Root (copy), OnReleaseUnlessTypingModule (upval), GetTextBoxFocused (copy)
		local SearchBarResult = p1.searchBar(p2)
		local Selection = p1.manager.getSelection(p2)
		local Selection1 = if Selection == nil then nil elseif Selection:IsA("ScrollingFrame") then Selection else Selection:FindFirstAncestorWhichIsA("ScrollingFrame")
		
		if next(T) ~= nil and SearchBarResult == v1 and Selection1 == ScrollingFrame then return end
		if next(T) ~= nil then
			Service:deregisterEventHandlers(Root, T)
			T = {}
		end
		v1 = SearchBarResult
		ScrollingFrame = Selection1
		local t = {}
		
		if SearchBarResult ~= nil then
			t.Search = {
				handler = OnReleaseUnlessTypingModule(GetTextBoxFocused, function(_)
					-- upvalues: p1 (upval), SearchBarResult (copy)
					p1.manager.select(SearchBarResult)
					local SearchBarResult1 = if SearchBarResult:IsA("TextBox") then SearchBarResult else SearchBarResult:FindFirstChildWhichIsA("TextBox", true)
					
					if SearchBarResult1 then
						SearchBarResult1:CaptureFocus()
					end
				end)
			}
		end
		if Selection1 ~= nil then
			t.ScrollDown = {
				handler = OnReleaseUnlessTypingModule(GetTextBoxFocused, function(_)
					-- upvalues: Selection1 (copy)
					local YDelta = Selection1.AbsoluteCanvasSize.Y - Selection1.AbsoluteWindowSize.Y
					
					if YDelta - 350 <= Selection1.CanvasPosition.Y then
						Selection1.CanvasPosition = Vector2.new(0, YDelta)
						
						return
					else
						Selection1.CanvasPosition += Vector2.new(0, 300)
					end
				end)
			}
			t.ScrollUp = {
				handler = OnReleaseUnlessTypingModule(GetTextBoxFocused, function(_)
					-- upvalues: Selection1 (copy)
					local _ = Selection1.AbsoluteCanvasSize.Y - Selection1.AbsoluteWindowSize.Y
					
					if Selection1.CanvasPosition.Y <= 350 then
						Selection1.CanvasPosition = Vector2.new(0, 0)
						
						return
					else
						Selection1.CanvasPosition += Vector2.new(0, -300)
					end
				end)
			}
		end
		if next(t) ~= nil then
			Service:registerEventHandlers(Root, t)
			T = t
		end
	end)
	
	return function()
		-- upvalues: Effect (copy), T (ref), Service (copy), Root (copy)
		Effect()
		
		if next(T) ~= nil then
			Service:deregisterEventHandlers(Root, T)
			T = {}
		end
	end
end