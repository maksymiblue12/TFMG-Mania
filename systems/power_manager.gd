class_name PowerManager
extends Node2D

signal power_changed(new_power:float,new_stored_power:float)

enum METRIC_TYPE {production,consumption}

var building_metrics={}

var producers={}
var consumers={}
var batteries={"base":100}

var power_per_second:float=0.0
var stored_power:float=0.0
var producers_active:bool=true
var consumers_active:bool=true
var production_restart_threshold=0.95

func start_metric(source:Building,type:METRIC_TYPE,amount:float):
	if (source not in building_metrics):
		building_metrics[source]={"type":type,"data":[]}
	if (!building_metrics[source]["data"].is_empty() and !building_metrics[source]["data"][-1].has("end") and building_metrics[source]["data"][-1]["amount"]!=amount):
		end_metric(source)
	building_metrics[source]["data"].append({"amount":amount,"start":Time.get_ticks_msec()})

func end_metric(source:Building):
	if (source not in building_metrics): return
	if (building_metrics[source]["data"].is_empty()): return
	if (building_metrics[source]["data"][-1].has("end")): return
	building_metrics[source]["data"][-1]["end"]=Time.get_ticks_msec()

func start_production(source:Building,amount:float,toggle_function:Callable):
	start_metric(source,METRIC_TYPE.production,amount)
	producers[source]={"amount":amount,"toggle_function":toggle_function}
	if (!producers_active):
		toggle_function.call(true)

func stop_production(source:Building):
	end_metric(source)
	producers.erase(source)

func start_consumption(source:Building,amount:float,toggle_function:Callable):
	start_metric(source,METRIC_TYPE.consumption,amount)
	consumers[source]={"amount":amount,"toggle_function":toggle_function}
	if (!consumers_active):
		toggle_function.call(true)

func stop_consumption(source:Building):
	end_metric(source)
	consumers.erase(source)

func pause_producers():
	for p in producers.values():
		p["toggle_function"].call(true)
	producers_active=false

func start_producers():
	for p in producers.values():
		p["toggle_function"].call(false)
	producers_active=true

func pause_consumers():
	for p in consumers.values():
		p["toggle_function"].call(true)
	consumers_active=false

func start_consumers():
	for p in consumers.values():
		p["toggle_function"].call(false)
	consumers_active=true

func _process(delta: float) -> void:
	var production:float=0
	var consumption:float=0
	var capacity:float=0

	for p in producers.values():
		production+=p["amount"]
	for c in consumers.values():
		consumption+=c["amount"]
	for b in batteries.values():
		capacity+=b

	power_per_second=production-consumption
	if (!consumers_active and power_per_second>0):
		start_consumers()
	stored_power+=power_per_second*delta
	if (stored_power<=0):
		pause_consumers()
	stored_power=clamp(stored_power,0,capacity)

	if (stored_power==capacity):
		pause_producers()
	elif (!producers_active and stored_power<=capacity*production_restart_threshold):
		start_producers()

	sync_power()

func sync_power():
	power_changed.emit(power_per_second,stored_power)
