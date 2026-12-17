class_name PowerManager
extends Node2D

signal power_changed(new_power:int)

var power_buildings={}
var power:int=0

func add_power_building(building:Building):
	power_buildings[building]={"power_over_last_minute":0,"times_power_added":0}

func add_power(source:Building,amount:int):
	power_buildings[source]["power_over_last_minute"]+=amount
	power_buildings[source]["times_power_added"]+=1
	power+=amount
	power_changed.emit(power)

func remove_power(source:Building,amount:int):
	if (power-amount<0):
		return false
	power_buildings[source]["power_over_last_minute"]-=amount
	power_buildings[source]["times_power_added"]+=1
	power-=amount
	power_changed.emit(power)
	return true

func sync_power():
	power_changed.emit(power)
