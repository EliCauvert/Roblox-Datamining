return (table.freeze({
	SduiDialogRoute = require(script:FindFirstAncestor("SduiFoundation").Parent.Host.createDialogRoute)("SduiDialogRoute"),
	Routes = table.freeze({ SduiDialogRoute = "SduiDialogRoute" })
}))