local key = ModPath .. '	' .. RequiredScript
if _G[key] then return else _G[key] = true end

local ac_original_connectionnetworkhandler_syncoutfit = ConnectionNetworkHandler.sync_outfit
function ConnectionNetworkHandler:sync_outfit(outfit_string, outfit_version, outfit_signature, sender)
	local peer = self._verify_sender(sender)
	if not peer then
		return
	end

	if not Anticrash:check_outfit_string(outfit_string, peer) then
		Anticrash:take_action_against_peer(peer, 'sync_outfit (manual)')
		return
	end

	ac_original_connectionnetworkhandler_syncoutfit(self, outfit_string, outfit_version, outfit_signature, sender)
end
