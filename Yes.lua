local allowedPlayers = {
	["YEchanmg"] = true
}

game.Players.PlayerAdded:Connect(function(player)
	if allowedPlayers[player.Name] then
		player.CharacterAdded:Connect(function(character)
			wait(1)
			
			local btools = Instance.new("HopperBin")
			btools.BinType = Enum.BinType.Clone
			btools.Name = "Clone Tool"
			btools.Parent = player.Backpack
			
			local deleteTool = Instance.new("HopperBin")
			deleteTool.BinType = Enum.BinType.GameTool
			deleteTool.Name = "Delete Tool"
			deleteTool.Parent = player.Backpack
		end)
	end
end)
