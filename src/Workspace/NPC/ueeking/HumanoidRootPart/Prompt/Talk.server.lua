--local QuestModule = require(game:GetService("ServerStorage"):WaitForChild("Quest"))

local ProximityPrompt = script.Parent

local ServerStorage = game:GetService("ServerStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local ProximityPrompt = script.Parent

local reroll = require(game.ServerScriptService["Game Director"].RaceChooser)
	
local DialogueModule = require(ServerStorage.Modules.DialogueModule)

local Name = "ueeking"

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
		DialogueModule:Dialogue(Player, Properties, "Tell me when you want.")
		task.wait(1)
		DialogueModule:CloseDialogue(Player)
	end

	local Clicked = function()
		DialogueModule:ClearOptions(Player)
		if Player.Stats.SoruPotential.Value >= 70 then
			DialogueModule:Dialogue(Player, Properties, "You're worty, go enjoy it.")
			local chr = Player.Character
			Player.Stats.Soru.Value = true
			game.ReplicatedStorage.Remotes.ClientFX:FireAllClients("LearnSoru",{Origin = chr.HumanoidRootPart})
		else
			DialogueModule:Dialogue(Player, Properties, "Well, ill teach you when you get worth.")
		end
		
		task.wait(3)
		
		DialogueModule:CloseDialogue(Player)
	end

	DialogueModule:Dialogue(Player, Properties, "Do you want to learn something cool?")
	
	if Player.Stats.Soru.Value then
		DialogueModule:Dialogue(Player, Properties, "What's up?")
		task.wait(1.5)

		DialogueModule:CloseDialogue(Player)
	else
		local Yes = DialogueModule:AddOption(Player, "Yes", 1)
		Yes.OptionButton.MouseButton1Click:Connect(Clicked)

		local ByeButton = DialogueModule:AddOption(Player, "No", 2)
		ByeButton.OptionButton.MouseButton1Click:Connect(Bye)
	end
	

end

ProximityPrompt.Triggered:connect(Clicked)