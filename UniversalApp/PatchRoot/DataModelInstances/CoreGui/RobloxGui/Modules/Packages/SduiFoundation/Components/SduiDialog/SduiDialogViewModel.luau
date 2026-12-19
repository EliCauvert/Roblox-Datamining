local Parent = script:FindFirstAncestor("Components").Parent.Parent
local DialogContentModule = require(Parent.AppShell.dialogContent)
local ReportShellErrorModule = require(Parent.AppShell.reportShellError)
local SignalsModule = require(Parent.Signals)

local function _(TestId, Variant, Text, Icon, InputDelay, p1, p2)
	return {
		testId = TestId,
		variant = Variant,
		text = Text,
		icon = Icon,
		inputDelay = InputDelay,
		onActivated = function()
			-- upvalues: p1 (copy), p2 (copy)
			if p1 ~= nil then
				p1()
				
				if p2 ~= nil then
					p2()
				end
			end
		end
	}
end

local function contentOf(InputsResult)
	local Config = if InputsResult.image == nil then nil else {
		image = InputsResult.image,
		aspectRatio = if InputsResult.imageHeight == nil then InputsResult.imageAspectRatio or 1.7777777777777777 else InputsResult.imageAspectRatio,
		height = InputsResult.imageHeight,
		scaleType = InputsResult.imageScaleType,
		style = InputsResult.imageStyle
	}
	local List = nil
	
	if InputsResult.primaryButtonAction ~= nil or InputsResult.primaryButtonText ~= nil or InputsResult.primaryButtonIcon ~= nil then
		List = List or {}
		local PrimaryButtonAction = InputsResult.primaryButtonAction
		local PrimaryButtonSideEffectAction = InputsResult.primaryButtonSideEffectAction
		table.insert(List, {
			testId = "--sdui-dialog-primary-button",
			variant = "Emphasis",
			text = InputsResult.primaryButtonText,
			icon = InputsResult.primaryButtonIcon,
			inputDelay = InputsResult.primaryButtonInputDelay,
			onActivated = function()
				-- upvalues: PrimaryButtonAction (copy), PrimaryButtonSideEffectAction (copy)
				if PrimaryButtonAction ~= nil then
					PrimaryButtonAction()
					
					if PrimaryButtonSideEffectAction ~= nil then
						PrimaryButtonSideEffectAction()
					end
				end
			end
		})
	end
	if InputsResult.secondaryButtonAction ~= nil or InputsResult.secondaryButtonText ~= nil or InputsResult.secondaryButtonIcon ~= nil then
		List = List or {}
		local SecondaryButtonActionFunction = InputsResult.secondaryButtonAction
		local SecondaryButtonSideEffectActionFunction = InputsResult.secondaryButtonSideEffectAction
		table.insert(List, {
			testId = "--sdui-dialog-secondary-button",
			variant = "Standard",
			text = InputsResult.secondaryButtonText,
			icon = InputsResult.secondaryButtonIcon,
			inputDelay = InputsResult.secondaryButtonInputDelay,
			onActivated = function()
				-- upvalues: SecondaryButtonActionFunction (copy), SecondaryButtonSideEffectActionFunction (copy)
				if SecondaryButtonActionFunction ~= nil then
					SecondaryButtonActionFunction()
					
					if SecondaryButtonSideEffectActionFunction ~= nil then
						SecondaryButtonSideEffectActionFunction()
					end
				end
			end
		})
	end
	return {
		size = InputsResult.size,
		title = InputsResult.titleText,
		media = Config,
		actions = List,
		actionsLabel = InputsResult.actionsLabel,
		actionsOrientation = InputsResult.actionsOrientation or "Horizontal"
	}
end

return function(p1)
	-- upvalues: SignalsModule (copy), contentOf (copy), DialogContentModule (copy), ReportShellErrorModule (copy)
	local EntryKey = p1.entryKey
	
	if EntryKey == nil then
		ReportShellErrorModule("SduiDialog: no route entry to draw the Dialog in", { source = "SduiDialog" })
	else
		p1.scope.onDispose(DialogContentModule.hold(EntryKey, (SignalsModule.createComputed(function(p2)
			-- upvalues: contentOf (upval), p1 (copy)
			return (contentOf(p1.inputs(p2)))
		end))))
	end
	return {
		bodyNode = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).bodyComponent
		end,
		bodyText = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).bodyText
		end
	}
end