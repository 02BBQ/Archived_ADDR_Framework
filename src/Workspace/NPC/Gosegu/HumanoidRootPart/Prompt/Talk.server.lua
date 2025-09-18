--local QuestModule = require(game:GetService("ServerStorage"):WaitForChild("Quest"))

local ProximityPrompt = script.Parent

local DialogueModule = require(game.ServerStorage.Modules.DialogueModule)

local Name = "Segu"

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

	local Bye = function()

		DialogueModule:ClearOptions(Player)
		DialogueModule:Dialogue(Player, Properties, "GRRRRRRRRRRRR YOU POO")
		task.wait(1)
		DialogueModule:CloseDialogue(Player)
	end

	local Clicked = function()
		--buy
		DialogueModule:ClearOptions(Player)
		DialogueModule:Dialogue(Player, Properties, 'hnngh thx')
		task.wait(1.5)
		--[[local chr = Player.Character
		Player.PlayerStat.Ability.Value = "None"
		chr.Humanoid.Health = 0]]
		DialogueModule:CloseDialogue(Player)
	end

	DialogueModule:Dialogue(Player, Properties, "hi hi im gosegu pls use Dough Z on me pls pls")

	local Yes = DialogueModule:AddOption(Player, "Okay", 1)
	Yes.OptionButton.MouseButton1Click:Connect(Clicked)

	local ByeButton = DialogueModule:AddOption(Player, "hell nah bro", 2)
	ByeButton.OptionButton.MouseButton1Click:Connect(Bye)
end

ProximityPrompt.Triggered:connect(Clicked)