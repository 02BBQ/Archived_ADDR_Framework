--local QuestModule = require(game:GetService("ServerStorage"):WaitForChild("Quest"))

local ProximityPrompt = script.Parent

local DialogueModule = require(game.ServerStorage.Modules.DialogueModule)

local Name = "Bocchi [Weapon giver]"

local Properties = {}

Properties.Name = Name
--"rbxassetid://2469886818
Properties.TextSound = "rbxassetid://2469886818"
Properties.RegularDelay = 0.02
Properties.DotDelay = 0.1
Properties.SoundType = "Singular"

local function Clicked(Player)
	if Player.Character:FindFirstChild"TalkingToNPC" then return end
	DialogueModule:OpenDialogue(Player)

	local Buy = function()

		DialogueModule:ClearOptions(Player)
		DialogueModule:Dialogue(Player, Properties, "Here is ur weapons bro")
		require(game.ServerScriptService.InvHandler.Inventory).AddItem("SilverStar",Player.UserId,Player)
		require(game.ServerScriptService.InvHandler.Inventory).AddItem("Mirage Edge",Player.UserId,Player)
		require(game.ServerScriptService.InvHandler.Inventory).AddItem("BingDagger",Player.UserId,Player)
		require(game.ServerScriptService.InvHandler.Inventory).AddItem("Seele",Player.UserId,Player)
		task.wait(1)
		DialogueModule:CloseDialogue(Player)
	end
	
	local Nothing = function()
		--buy
		DialogueModule:ClearOptions(Player)
		DialogueModule:Dialogue(Player, Properties, 'Ok.')
		task.wait(1.5)
		DialogueModule:CloseDialogue(Player)
	end

	DialogueModule:Dialogue(Player, Properties, "What u want? (Answer in 5 sec or im gonna kill u)")

	local Yes = DialogueModule:AddOption(Player, "give me weapons", 1)
	Yes.OptionButton.MouseButton1Click:Connect(Buy)

	local NothingButton = DialogueModule:AddOption(Player, "No", 2)
	NothingButton.OptionButton.MouseButton1Click:Connect(Nothing)
end

ProximityPrompt.Triggered:connect(Clicked)