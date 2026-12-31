local DictationAnalyticsModule = require(script.Parent.DictationAnalytics)
local _ = require(script.Parent.useDictationSendTelemetry)
local ComputeEditDistanceModule = require(script:FindFirstAncestor("DictationCore").Utils.computeEditDistance)
local Properties = DictationAnalyticsModule.Properties

local function _(Text: string, EndIndex: number)
	if EndIndex < #Text then
		return string.sub(Text, 1, EndIndex), true
	else
		return Text, false
	end
end

return function(p1, p2, p3, EndIndex: number)
	-- upvalues: Properties (copy), ComputeEditDistanceModule (copy), DictationAnalyticsModule (copy)
	local TextStt = p2.textStt or ""
	local TextSent = p2.textSent or p3
	local Flag = nil
	local Segment = nil
	
	if EndIndex < #TextStt then
		Segment = string.sub(TextStt, 1, EndIndex)
		Flag = true
	else
		Segment = TextStt
		Flag = false
	end
	local Segment1 = nil
	local Flag1 = nil
	if EndIndex < #TextSent then
		Segment1 = string.sub(TextSent, 1, EndIndex)
		Flag1 = true
	else
		Segment1 = TextSent
		Flag1 = false
	end
	p1.fire(DictationAnalyticsModule.Events.MessageSent, {
		[Properties.SttMode] = p2.mode,
		[Properties.SttOutcome] = p2.outcome,
		[Properties.FinalCharCount] = #TextSent,
		[Properties.WasEdited] = TextStt ~= TextSent,
		[Properties.EditDistance] = ComputeEditDistanceModule(TextStt, TextSent),
		[Properties.TextStt] = Segment,
		[Properties.TextSent] = Segment1,
		[Properties.TextSttTruncated] = Flag,
		[Properties.TextSentTruncated] = Flag1
	})
	p1.reportMessageSentCounter(p2.mode)
end