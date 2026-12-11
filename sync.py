from PIL import Image
from io import BytesIO
import requests

SCRIPT_URL="https://tfmg-mania.maksymi-blue.workers.dev/"
SESSION=requests.Session()


def sync_item_registers():
	print("Syncing items")

	print("Fetching data from the web ...",end="")
	data=SESSION.get(f"{SCRIPT_URL}?search_type=sheets&type=item").json()
	print(" ok")

	item_ids="enum ITEM_TYPE {NONE,"
	registers=""

	for i,item in enumerate(data):
		print(f" - Adding {item['item_name']}")
		item_ids+=item["_id"]+","
		registers+=f"\tregister_item(ITEM_TYPE.{item['_id']},{i},\"{item['_id']}\",preload(\"res://assets/textures/items/{item['item_image_name']}\"),{item['item_cost']})\n"

	item_ids+="}"
	registers=registers[:-1]

	print("Scanning 'game_constants.gd' ...",end="")
	with open("./game_constants.gd","r") as f:
		lines=f.read().split("\n")
		start=enum=-1

		for i in range(len(lines)):
			if (lines[i].strip().startswith("enum ITEM_TYPE")):
				enum=i
			if (lines[i].strip().startswith("func _init()")):
				start=i

		if (start==-1):
			print("\nCould not find '_init()' function in game_constants.gd!")
			return
		elif (enum==-1):
			print("\nCould not find 'ITEM_TYPE' enum in game_constants.gd!")
			return

		start+=1
		end=start
		while (lines[end].startswith("\tregister_item")):
			end+=1

		lines[enum]=item_ids
		lines[start:end]=[registers]
	print(" ok")

	print("Updating 'game_constants.gd' ...",end="")
	with open("./game_constants.gd","w") as f:
		f.write("\n".join(lines))
	print(" ok")

	print("Synced items\n")

def sync_item_assets():
	print("Syncing item assets")

	print("Fetching data from the web ...",end="")
	data=SESSION.get(f"{SCRIPT_URL}?search_type=sheets&type=item").json()
	print(" ok")

	assets={}
	for item in data:
		print(f"Finding asset for '{item['item_name']}'")
		data=SESSION.get(f"{SCRIPT_URL}?search_type=drive&path=assets%2Fitems%2F{item['item_image_name']}").json()
		assets[item["item_image_name"]]=("failed" if data.get("failed",False) else data["_id"])

	for k,v in assets.items():
		print(f"Fetching {k}")
		if (v=="failed"):
			img=Image.open(f"./assets/textures/items/none.png")
			img.save(f"./assets/textures/items/{k}")
			continue
		img_data=SESSION.get(f"{SCRIPT_URL}?get_type=drive&_id={v}").content
		img=Image.open(BytesIO(img_data)).convert("RGBA")
		img.save(f"./assets/textures/items/{k}")

	print("Synced item assets\n")

def sync_building_assets():
	print("Syncing item assets")

	# do this differently
	# print("Fetching data from the web ...",end="")
	# data=SESSION.get(f"{SCRIPT_URL}?search_type=sheets&type=item").json()
	# print(" ok")

	data=["sewage_port.png","item_creator.png","item_black_hole.png","incinerator.png","furnace.png","belt.png","belt_splitter.png","belt_merger","belt_launcher_start.png","belt_launcher_end.png"]

	assets={}
	for item in data:
		print(f"Finding asset for '{item}'")
		data=SESSION.get(f"{SCRIPT_URL}?search_type=drive&path=assets%2Fitems%2F{item}").json()
		assets[item["item_image_name"]]=("failed" if data.get("failed",False) else data["_id"])

	for k,v in assets.items():
		print(f"Fetching {k}")
		if (v=="failed"):
			img=Image.open(f"./assets/textures/items/none.png")
			img.save(f"./assets/textures/items/{k}")
			continue
		img_data=SESSION.get(f"{SCRIPT_URL}?get_type=drive&_id={v}").content
		img=Image.open(BytesIO(img_data)).convert("RGBA")
		img.save(f"./assets/textures/items/{k}")

	print("Synced item assets\n")

# sync_item_registers()
# sync_item_assets()