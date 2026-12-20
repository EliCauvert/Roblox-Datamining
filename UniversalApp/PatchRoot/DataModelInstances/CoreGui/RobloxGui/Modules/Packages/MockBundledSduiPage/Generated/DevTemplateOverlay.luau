local Parent = script:FindFirstAncestor("MockBundledSduiPage").Parent
local RunAppSduiInstallerOnceFunction = require(Parent.SduiBuilder.AppSduiInstaller).runAppSduiInstallerOnce
local SduiTemplateBundleModule = require(Parent.SduiBuilder.sduiTemplateBundle)

return function()
	-- upvalues: RunAppSduiInstallerOnceFunction (copy), SduiTemplateBundleModule (copy), Parent (copy)
	RunAppSduiInstallerOnceFunction()
	local GetResult = SduiTemplateBundleModule.get()
	local Tbl = {}
	local Tbl1 = {}
	
	if GetResult ~= nil then
		for i, mapping in GetResult.mappings do
			Tbl[i] = mapping
		end
		for i1, template in GetResult.templates do
			Tbl1[i1] = template
		end
	end
	Tbl.MockBundledSduiPage = table.freeze({ MockBundledBody = "mock-bundled-body-v1" })
	
	Tbl1["mock-bundled-body-v1"] = function()
		-- upvalues: Parent (upval)
		return require(Parent.MockBundledSduiPage.Generated.MockBundledSduiPageBundledTemplates).templates["mock-bundled-body-v1"]
	end
	
	SduiTemplateBundleModule.set({
		bundleId = (if GetResult == nil then "" else GetResult.bundleId) .. "+dev.f8db5ab79520e174",
		mappings = table.freeze(Tbl),
		templates = table.freeze(Tbl1),
		literals = function()
			-- upvalues: GetResult (copy)
			local Tbl = {}
			local LiteralsResult = if GetResult == nil then nil else GetResult.literals()
			
			if LiteralsResult ~= nil then
				for i, value in LiteralsResult do
					Tbl[i] = value
				end
			end
			for i1, value1 in require(script.Parent.DevTemplateOverlayLiterals.MockBundledSduiPageLiterals_en_us) do
				Tbl[i1] = value1
			end
			return table.freeze(Tbl)
		end
	})
end