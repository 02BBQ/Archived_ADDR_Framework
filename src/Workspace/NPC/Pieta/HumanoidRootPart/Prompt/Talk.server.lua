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

local Name = "Pieta"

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
		DialogueModule:Dialogue(Player, Properties, "Hey!")
		task.wait(1)
		DialogueModule:CloseDialogue(Player)
	end

	local Clicked = function()
		DialogueModule:ClearOptions(Player)
		DialogueModule:Dialogue(Player, Properties, "Beat them please")
		
		task.wait(1)
		--[[local chr = Player.Character
		Player.PlayerStat.Ability.Value = "None"
		chr.Humanoid.Health = 0]]
		DialogueModule:CloseDialogue(Player)
	end

	DialogueModule:Dialogue(Player, Properties, "Please help me!")

	local Yes = DialogueModule:AddOption(Player, "Ok!", 1)
	Yes.OptionButton.MouseButton1Click:Connect(Clicked)

	local ByeButton = DialogueModule:AddOption(Player, "Ehh, Sorry.", 2)
	ByeButton.OptionButton.MouseButton1Click:Connect(Bye)

end

ProximityPrompt.Triggered:connect(Clicked)