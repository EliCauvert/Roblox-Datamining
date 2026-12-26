-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.7ms ]]

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SduiBuilderTypesModule = require(SduiCoreSystem.SduiBuilderTypes)
local _ = require(SduiCoreSystem.SduiComponentType)
local _ = require(SduiCoreSystem.SduiConfigTypes)
local SduiErrorType = require(SduiCoreSystem.SduiErrors).SduiErrorType
local SduiParseHelpersModule = require(SduiCoreSystem.SduiParseHelpers)
local SduiBuilderProcessingPhase = SduiBuilderTypesModule.SduiBuilderProcessingPhase
local ServerBindingPropMap = require(Parent.SduiCompat).ServerBindingPropMap

local function parseProps(ComponentType, Messages, Name, p1, p2, p3, Render)
	-- upvalues: SduiBuilderProcessingPhase (copy), ServerBindingPropMap (copy), parseProps (copy), ReactModule (copy), SduiErrorType (copy), CryoModule (copy), SduiParseHelpersModule (copy)
	if not Messages then return end
	assert(Messages, "props must exist")
	local p4 = p3 or p1.componentDefinitions:getPropParsers(ComponentType)
	
	if not p4 then return end
	assert(p4, "componentInterface must exist")
	
	for PropName, Message in Messages do
		local Callback = p4[PropName]
		
		if Callback and (Render ~= SduiBuilderProcessingPhase.Render or p1.componentDefinitions:doesParserRequireRenderContext(Callback)) then
			local Success, Result = pcall(function()
				-- upvalues: Callback (copy), Message (copy), ServerBindingPropMap (upval), parseProps (upval), ComponentType (copy), Name (copy), p1 (copy), p2 (copy), Render (copy), ReactModule (upval)
				if typeof(Callback) == "table" then
					if typeof(Message) ~= "table" then
						error({
							message = `Invalid input {typeof(Message)} for prop. Expected table`
						})
					end
					local v1 = nil
					
					for i, _ in Message do
						local ServerBindingProp = ServerBindingPropMap[i]
						
						if ServerBindingProp then
							v1 = v1 or {}
							v1[i] = ServerBindingProp
						end
					end
					if v1 then
						for i, Value in v1 do
							Message[Value] = Message[i]
						end
					end
					parseProps(ComponentType, Message, Name, p1, p2, Callback, Render)
					
					return Message
				elseif Message == "NULL_PROP" then
					return ReactModule.None
				else
					return Callback(Message, p1, p2, Render)
				end
			end)
			
			if not Success then
				p1.dependencies.logger.reportError(SduiErrorType.FailedToParseProp, CryoModule.Dictionary.union({
					name = Name,
					componentType = ComponentType,
					propName = PropName,
					value = SduiParseHelpersModule.stringifyValue(Message)
				}, if typeof(Result) == "table" then Result elseif typeof(Result) == "string" then { message = Result } else {}), p1.appPage)
				
				if typeof(Result) == "table" then
					if Result.overrideValue then
						Messages[PropName] = Result.overrideValue
					else
						Messages[PropName] = nil
					end
				end
			elseif Result == ReactModule.None then
				Messages[PropName] = nil
			else
				Messages[PropName] = Result
			end
		end
	end
end

return parseProps