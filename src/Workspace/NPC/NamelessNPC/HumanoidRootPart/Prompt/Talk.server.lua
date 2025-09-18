--local QuestModule = require(game:GetService("ServerStorage"):WaitForChild("Quest"))

local ProximityPrompt = script.Parent

local ServerStorage = game:GetService("ServerStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local ProximityPrompt = script.Parent

--[[ProximityPrompt.Triggered:connect(function(Player)
	if Player and Player.Character then
		QuestModule.CreatQuest({Player = Player,Quest = "Beat Furry"})
	end
end)]]

local DialogueModule = require(ServerStorage.Modules.DialogueModule)

local Name = "Tori"

local Properties = {}

Properties.Name = Name
--"rbxassetid://2469886818
Properties.TextSound = "rbxassetid://2469886818"
Properties.RegularDelay = 0.02
Properties.DotDelay = 0.1
Properties.SoundType = "Singular"

local QuestModule = require(ServerStorage.Modules.Quest)

local function Clicked(Player)
	if Player.Character:FindFirstChild"TalkingToNPC" then return end
	DialogueModule:OpenDialogue(Player)

	local Bye = function()
		
		DialogueModule:ClearOptions(Player)
		DialogueModule:Dialogue(Player, Properties, "Cya!")
		task.wait(1)
		DialogueModule:CloseDialogue(Player)
	end

	local Clicked = function()
		DialogueModule:ClearOptions(Player)
		if Player.Stats.Quest.Value == "" then
			DialogueModule:Dialogue(Player, Properties, "Here is Quest")
			QuestModule.CreatQuest(Player,"Test Quest")
		else
			DialogueModule:Dialogue(Player, Properties, "You Already Have Quest")
		end
		task.wait(1)
		DialogueModule:CloseDialogue(Player)
	end

	DialogueModule:Dialogue(Player, Properties, "This quest is for Test. Wanna take?")

	local Yes = DialogueModule:AddOption(Player, "Yes", 1)
	Yes.OptionButton.MouseButton1Click:Connect(Clicked)

	local ByeButton = DialogueModule:AddOption(Player, "No", 2)
	ByeButton.OptionButton.MouseButton1Click:Connect(Bye)

end

ProximityPrompt.Triggered:connect(Clicked)