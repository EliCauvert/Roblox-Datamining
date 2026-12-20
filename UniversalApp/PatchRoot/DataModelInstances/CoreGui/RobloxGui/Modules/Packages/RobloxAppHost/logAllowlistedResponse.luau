local SummarizeProtoResponseModule = require(script.Parent.summarizeProtoResponse)

local function _(Text: string)
	local t = {}
	
	if type(Text) == "string" then
		for i in string.gmatch(Text, "[^,%s]+") do
			t[i] = true
		end
	end
	return t
end

return {
	ATTRIBUTE = "LogResponseBodies",
	FULL_ATTRIBUTE = "LogResponseBodiesFull",
	PREFIX = "[RobloxAppHost response body]",
	log = function(p1, p2, LogResponseBodiesAttribute, p3, LogResponseBodiesFullAttribute)
		-- upvalues: SummarizeProtoResponseModule (copy)
		local Text = LogResponseBodiesAttribute
		
		if Text == nil then
			Text = workspace:GetAttribute("LogResponseBodies")
		end
		local t = {}
		
		if type(Text) == "string" then
			for i in string.gmatch(Text, "[^,%s]+") do
				t[i] = true
			end
		end
		if not t[p1] then return end
		local Callback: (any) -> () = p3 or print
		local SummarizeResult = SummarizeProtoResponseModule.summarize(p1, p2)
		
		if SummarizeResult == nil then
			Callback(`[RobloxAppHost response body] {p1} {p2}`)
			
			return
		end
		Callback(`[RobloxAppHost response body] {SummarizeResult.line}`)
		local LogResponseBodiesFullAttribute1 = LogResponseBodiesFullAttribute
		
		if LogResponseBodiesFullAttribute1 == nil then
			LogResponseBodiesFullAttribute1 = workspace:GetAttribute("LogResponseBodiesFull")
		end
		if LogResponseBodiesFullAttribute1 == true then
			Callback(`[RobloxAppHost response body] {p1} full {SummarizeProtoResponseModule.toJson(SummarizeResult.decoded)}`)
		end
	end
}