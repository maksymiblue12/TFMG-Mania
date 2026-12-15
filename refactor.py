import os
from os.path import join as pth_join
from textwrap import dedent

print("DONT RUN THIS FILE, IT WILL BREAK EVERYTHING, ONLY KEEPING IT FOR FUTURE REFERENCE\n")
raise NotImplementedError

files=[]
for r,_,fs in os.walk("./tiles/"):
	for f in fs:
		if (f.endswith(".gd")):
			files.append(pth_join(r,f).replace("\\","/"))

accepted_classes=["Building"]

found=True
while (found):
	found=False
	for fs in files:
		with open(fs,"r") as f:
			name=f.readline().strip().replace("class_name ","",count=1)
			extend=f.readline().strip().replace("extends ","",count=1)
			if (name not in accepted_classes and extend in accepted_classes):
				accepted_classes.append(name)
				found=True

ok_files=[]
for fs in files:
	with open(fs,"r") as f:
		name=f.readline().strip().replace("class_name ","",count=1)
		extend=f.readline().strip().replace("extends ","",count=1)
		if (extend in accepted_classes):
			ok_files.append(fs)

def format_txt(data):
	scene=""
	scene_pos=-1
	for i,v in enumerate(data):
		if (v.strip().startswith("scene=")):
			scene=v.strip().partition("=")[2]
			scene_pos=i
			break
	if (scene==""):
		print("Scene not found")
		return data

	new=dedent(f"""
	#region Static
	static func get_scene():
		return {scene}

	static func get_tile_picker_image():
		return aaa
	#endregion""")

	pos=-1

	var=-1
	found=False
	for i,v in enumerate(data):
		if (v.strip().startswith("#region Variables")):
			found=True
		if (found and v.strip().startswith("#endregion")):
			var=i
			break
	if (var==-1):
		print("not found Variables")
		helper=-1
		for i,v in enumerate(data):
			if (v.strip().startswith("#region Helpers")):
				helper=i-2
				break
		if (helper==-1):
			print("not found helper")
			anyr=-1
			for i,v in enumerate(data):
				if (v.strip().startswith("#region")):
					anyr=i-2
					break
			if (anyr==-1):
				raise ValueError()
			else:
				pos=anyr
		else:
			pos=helper
	else:
		pos=var

	data.pop(scene_pos)
	data.insert(pos+1,new)

	return data

for ind,fs in enumerate(ok_files):
	with open(fs,"r") as f:
		txt=f.read().split("\n")
	out="\n".join(format_txt(txt))
	with open(fs,"w") as f:
		f.write(out)