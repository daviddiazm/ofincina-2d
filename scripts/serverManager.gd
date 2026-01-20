extends Node
class_name server_manager
@export_category('Player')
@export var Player : PackedScene

@export_category("Path")
@export var main_scene: Node
@export var town: Node

@export_category("Atributes")
@export var addres: String
@export var port: String
@export var max_clients: int = 100 



var peer = ENetMultiplayerPeer.new()
enum connectionType {SERVER, CLIENT}

func createServer(_port: String = port):
	peer.create_server(_port.to_int(), max_clients)
	checktConnection(connectionType.SERVER)
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(player_connected)

func createClient(_addres: String = addres, _port: String = port):
	peer.create_client(_addres, _port.to_int())
	checktConnection(connectionType.CLIENT)
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(player_connected)

func player_connected(id: int = 1):
	var player = Player.instantiate()
	player.name = str(id)
	print(player.name)
	#main_scene.add_child(player, true)
	town.add_child(player, true)


func checktConnection(type: connectionType):
	if peer.get_connection_status() == MultiplayerPeer.CONNECTION_DISCONNECTED:
		if type == connectionType.SERVER:
			OS.alert("Error al crear el servidor")
		else: 
			OS.alert("Error al unirse a la partida")
		return
