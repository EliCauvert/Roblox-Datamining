local Parent = script:FindFirstAncestor("SduiPage").Parent
local PromiseModule = require(Parent.Promise)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local GetSduiLoggerFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiLogger
local GetSduiTemplateStoreModule = require(Parent.SduiBuilder.getSduiTemplateStore)

local function hasTemplates(Name, p1): boolean
	-- upvalues: GetSduiTemplateStoreModule (copy)
	local SduiTemplateStoreModule = GetSduiTemplateStoreModule()
	local CachedRobloxComponentToTemplateId = SduiTemplateStoreModule.getCachedRobloxComponentToTemplateId(Name)
	
	for _, component in p1.components do
		local CachedRobloxComponentToTemplateIdEntry = CachedRobloxComponentToTemplateId[component]
		
		if CachedRobloxComponentToTemplateIdEntry == nil or SduiTemplateStoreModule.getTemplate(CachedRobloxComponentToTemplateIdEntry) == nil then
			return false
		end
	end
	return true
end

local function fail(Name, Message)
	-- upvalues: GetSduiLoggerFunction (copy), SduiErrorsModule (copy), PromiseModule (copy)
	GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToPrewarmTemplates, { message = Message, name = Name }, Name)
	
	return PromiseModule.reject(Message)
end

return function(Name, p2, Callback)
	-- upvalues: hasTemplates (copy), GetSduiLoggerFunction (copy), SduiErrorsModule (copy), PromiseModule (copy), fail (copy)
	if hasTemplates(Name, p2) then
		Callback(true):catch(function()
			-- upvalues: GetSduiLoggerFunction (upval), SduiErrorsModule (upval), Name (copy)
			GetSduiLoggerFunction().reportError(SduiErrorsModule.SduiErrorType.FailedToPrewarmTemplates, {
				message = `{Name} templates could not be fetched; the cached ones stay`,
				name = Name
			}, Name)
		end)
		
		return PromiseModule.resolve(nil)
	else
		return Callback(false):andThen(function()
			-- upvalues: hasTemplates (upval), Name (copy), p2 (copy), PromiseModule (upval), fail (upval)
			return if hasTemplates(Name, p2) then PromiseModule.resolve(nil) else fail(Name, `{Name} templates or mapping are missing`)
		end, function()
			-- upvalues: fail (upval), Name (copy)
			return fail(Name, `{Name} templates could not be fetched`)
		end)
	end
end