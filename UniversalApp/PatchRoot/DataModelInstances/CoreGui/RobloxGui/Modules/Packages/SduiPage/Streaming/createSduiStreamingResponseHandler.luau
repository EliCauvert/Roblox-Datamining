local _ = script:FindFirstAncestor("SduiPage").Parent
local SduiStreamingResponseUtilitiesModule = require(script.Parent.SduiStreamingResponseUtilities)

return function(p1)
	-- upvalues: SduiStreamingResponseUtilitiesModule (copy)
	local Count = 0
	local Value = nil
	local Value1 = nil
	local Text = ""
	
	local function processExtractedFrames(List)
		-- upvalues: p1 (copy), Count (ref), Value (ref), Value1 (ref)
		local ProcessFrameResult2 = nil
		for _, value in List do
			local ProcessFrameResult
			ProcessFrameResult, ProcessFrameResult2 = p1.processFrame(value)
			
			if not ProcessFrameResult then
				Value1 = ProcessFrameResult2
				break
			end
			Count += 1
			Value = ProcessFrameResult2
		end
	end
	
	local function _(p2)
		-- upvalues: SduiStreamingResponseUtilitiesModule (upval), Value1 (ref), Text (ref), processExtractedFrames (copy)
		local Success, Result, Result3 = pcall(SduiStreamingResponseUtilitiesModule.extractFrames, p2)
		
		if Success then
			Text = Result3
			processExtractedFrames(Result)
			
			return
		else
			Value1 = Result
		end
	end
	
	return {
		handleChunk = function(Text1)
			-- upvalues: p1 (copy), Value1 (ref), Text (ref), SduiStreamingResponseUtilitiesModule (upval), processExtractedFrames (copy)
			p1.loadTimer.logUiStreamChunkReceived()
			
			if #Text1 == 0 or Value1 ~= nil then return end
			Text ..= Text1
			local Success, Result, Result3 = pcall(SduiStreamingResponseUtilitiesModule.extractFrames, Text)
			
			if Success then
				Text = Result3
				processExtractedFrames(Result)
				
				return
			else
				Value1 = Result
			end
		end,
		finalize = function(Buf)
			-- upvalues: Count (ref), SduiStreamingResponseUtilitiesModule (upval), Text (ref), Value1 (ref), processExtractedFrames (copy), p1 (copy), Value (ref)
			if Count == 0 and not SduiStreamingResponseUtilitiesModule.isEmptyResponseBody(Buf) then
				local Text1 = if typeof(Buf) == "buffer" then buffer.tostring(Buf) else Buf
				
				if typeof(Text1) == "string" and #Text1 > 0 then
					Text = Text1
					local Success, Result, Result3 = pcall(SduiStreamingResponseUtilitiesModule.extractFrames, Text)
					
					if Success then
						Text = Result3
						processExtractedFrames(Result)
					else
						Value1 = Result
					end
				end
			end
			return if Value1 == nil then if #Text > 0 then {
				isOk = false,
				value = `Streaming response for {p1.configKey} ended with {#Text} undecoded bytes remaining`
			} elseif Count > 0 then { isOk = true, value = Value } else {
				isOk = false,
				value = `Streaming request for {p1.configKey} completed without receiving data`
			} else { isOk = false, value = Value1 }
		end
	}
end