local DictationCore = script:FindFirstAncestor("DictationCore")
local ReactModule = require(DictationCore.Parent.React)
local DictationAnalyticsModule = require(script.Parent.DictationAnalytics)
local _ = require(DictationCore.Dictation.DictationMode)

local function classifyEditType(Text1: string, Text: string)
	-- upvalues: DictationAnalyticsModule (copy)
	return if #Text == 0 then DictationAnalyticsModule.EditTypes.FullClear elseif #Text1 < #Text and string.sub(Text, 1, #Text1) == Text1 then DictationAnalyticsModule.EditTypes.Addition elseif #Text < #Text1 and string.sub(Text1, 1, #Text) == Text then DictationAnalyticsModule.EditTypes.Deletion else DictationAnalyticsModule.EditTypes.Mixed
end

return function(p1)
	-- upvalues: ReactModule (copy), DictationAnalyticsModule (copy), classifyEditType (copy)
	local Analytics = p1.analytics
	local TextBoxRef = p1.textBoxRef
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function(Current, Mode)
		-- upvalues: Analytics (copy), UseRefResult1 (copy), UseRefResult (copy), DictationAnalyticsModule (upval)
		if Analytics ~= nil then
			UseRefResult1.current = Current
			UseRefResult.current = {
				mode = Mode,
				outcome = DictationAnalyticsModule.Outcomes.Full,
				textStt = Current
			}
			
			return
		end
	end, { Analytics })
	local UseResult1 = ReactModule.useCallback(function(TextSent)
		-- upvalues: Analytics (copy), UseRefResult (copy), UseRefResult2 (copy)
		if Analytics == nil then
			return nil
		end
		local Current = UseRefResult.current
		UseRefResult.current = nil
		
		if Current == nil then
			return nil
		else
			UseRefResult2.current = true
			Current.textSent = TextSent
			
			return Current
		end
	end, { Analytics })
	ReactModule.useEffect(function()
		-- upvalues: Analytics (copy), TextBoxRef (copy), UseRefResult1 (copy), UseRefResult2 (copy), UseRefResult (copy), DictationAnalyticsModule (upval), classifyEditType (upval)
		if Analytics == nil then
			return nil
		end
		local Current = TextBoxRef.current
		
		if Current == nil then
			return nil
		else
			local Connection = Current:GetPropertyChangedSignal("Text"):Connect(function()
				-- upvalues: UseRefResult1 (upval), UseRefResult2 (upval), Current (copy), UseRefResult (upval), DictationAnalyticsModule (upval), classifyEditType (upval), Analytics (upval)
				local Current1 = UseRefResult1.current
				
				if Current1 == nil then return end
				if UseRefResult2.current then
					UseRefResult2.current = false
					UseRefResult1.current = nil
					
					return
				end
				local Text = Current.Text
				
				if Text == Current1 then return end
				if UseRefResult.current then
					UseRefResult.current.outcome = DictationAnalyticsModule.Outcomes.Partial
				end
				Analytics.fire(DictationAnalyticsModule.Events.TextEdit, {
					[DictationAnalyticsModule.Properties.SttMode] = DictationAnalyticsModule.Modes.Standard,
					[DictationAnalyticsModule.Properties.EditType] = classifyEditType(Current1, Text)
				})
			end)
			
			return function()
				-- upvalues: Connection (copy)
				Connection:Disconnect()
			end
		end
	end, { Analytics, TextBoxRef })
	
	return ReactModule.useMemo(function()
		-- upvalues: UseResult (copy), UseResult1 (copy)
		return {
			stageTranscription = UseResult,
			consumeOnSend = UseResult1
		}
	end, { UseResult, UseResult1 })
end