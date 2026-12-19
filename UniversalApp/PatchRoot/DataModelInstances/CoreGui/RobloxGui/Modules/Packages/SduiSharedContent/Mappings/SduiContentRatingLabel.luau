local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SduiSharedContentContentRatingDescriptions = require(Parent.Host.HostScope).declare("SduiSharedContent.contentRatingDescriptions", function()
	return (setmetatable({}, { __mode = "k" }))
end)

local function appendNonEmpty(List, Descriptors)
	if Descriptors == nil then return end
	for _, descriptor in Descriptors do
		if type(descriptor) == "string" and descriptor ~= "" then
			table.insert(List, descriptor)
		end
	end
end

local function _(List): boolean
	if List == nil then
		return false
	end
	for _, value in List do
		if type(value) == "string" and value ~= "" then
			return true
		end
	end
	return false
end

local function joinDescription(PropsResult): string?
	-- upvalues: appendNonEmpty (copy)
	local Descriptors = PropsResult.descriptors
	local Flag = nil
	
	if Descriptors == nil then
		Flag = false
	else
		Flag = false
		
		for _, descriptor in Descriptors do
			if type(descriptor) == "string" and descriptor ~= "" then
				Flag = true
				break
			end
		end
	end
	if not Flag then
		local InteractiveElements = PropsResult.interactiveElements
		local Flag1 = nil
		
		if InteractiveElements == nil then
			Flag1 = false
		else
			Flag1 = false
			
			for _, interactiveElement in InteractiveElements do
				if type(interactiveElement) == "string" and interactiveElement ~= "" then
					Flag1 = true
					break
				end
			end
		end
		if not Flag1 then
			return nil
		end
	end
	local List = {}
	appendNonEmpty(List, PropsResult.descriptors)
	appendNonEmpty(List, PropsResult.interactiveElements)
	local DescriptionSeparator = PropsResult.descriptionSeparator
	
	return table.concat(List, if DescriptionSeparator == nil or DescriptionSeparator == "" then ", " else DescriptionSeparator)
end

return table.freeze({
	description = function(p1, p2)
		-- upvalues: HostFlagsModule (copy), SduiSharedContentContentRatingDescriptions (copy), joinDescription (copy)
		if not HostFlagsModule().FFlagSduiContentRatingLabelIarcSupport2 then
			return nil
		end
		local PropsResult = p1.props(p2)
		local Descriptors = PropsResult.descriptors or PropsResult.interactiveElements
		
		if Descriptors == nil then
			return nil
		end
		local GetResult = SduiSharedContentContentRatingDescriptions.get()
		local GetResultEntry = GetResult[Descriptors]
		
		if GetResultEntry == nil or GetResultEntry.descriptors ~= PropsResult.descriptors or GetResultEntry.interactiveElements ~= PropsResult.interactiveElements or GetResultEntry.separator ~= PropsResult.descriptionSeparator then
			local JoinDescriptionResult = joinDescription(PropsResult)
			GetResult[Descriptors] = {
				descriptors = PropsResult.descriptors,
				interactiveElements = PropsResult.interactiveElements,
				separator = PropsResult.descriptionSeparator,
				text = JoinDescriptionResult
			}
			
			return JoinDescriptionResult
		else
			return GetResultEntry.text
		end
	end,
	mode = function(p1, p2): string
		-- upvalues: HostFlagsModule (copy)
		if not HostFlagsModule().FFlagSduiContentRatingLabelIarcSupport2 then
			return "legacy"
		end
		local PropsResult = p1.props(p2)
		
		if PropsResult.title ~= nil and PropsResult.title ~= "" then
			return "iarc"
		end
		local Descriptors = PropsResult.descriptors
		local Flag = nil
		
		if Descriptors == nil then
			Flag = false
		else
			Flag = false
			
			for _, descriptor in Descriptors do
				if type(descriptor) == "string" and descriptor ~= "" then
					Flag = true
					break
				end
			end
		end
		if not Flag then
			local InteractiveElements = PropsResult.interactiveElements
			local Flag1 = nil
			
			if InteractiveElements == nil then
				Flag1 = false
			else
				Flag1 = false
				
				for _, interactiveElement in InteractiveElements do
					if type(interactiveElement) == "string" and interactiveElement ~= "" then
						Flag1 = true
						break
					end
				end
			end
			if not Flag1 then
				return "none"
			end
		end
		return "iarc"
	end,
	width = function(p3, p4)
		-- upvalues: GetRuntimeHostFunction (copy)
		return (p3.props(p4).width or 450) * GetRuntimeHostFunction().getDisplayStore().getPlatformScale(p4)
	end
})