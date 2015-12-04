## API : Scanning

These API are used to control BLE scanning :

* start a new scan with several input parameters such as scan type / scan duration ....
* stop a scan
* retrieving devices that have been found on network (scanning list)
* clearing this scanning list

## Set scan status

Start / Stop scanning with `boolean setScanStatus(String request)`

## Start scanning

### Continuous scan

Scan ending when `period` is reached (default value for `period` is 10 seconds)

![scan continuous](img/scan_continuous.png)

* Json input parameters

| key         | value type    |    value / description         |
|------------|---------------------|-----------------------|
| action      | int         |     ScanningAction.SCANNING_ACTION_START enum value  |
| type       | int         |     ScanningType.SCANNING_TYPE_CONTINUOUS  enum value |
| period    | int ( > 0 )        |     scanning period in second |

* Code example

Use `EventBuilder` class to build scan request : 

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.EventBuilder;

......


String request = EventBuilder.buildContinuousScan(10).toJsonString();

boolean status = bboxIotService.getBluetoothManager().setScanStatus(request);
```

<div></div>

### Periodic scan

Scan is configured with a given period and a given duty cycle

![scan periodic](img/scan_periodic.png)

* Json input parameters

| key        | value type    |    value / description         |
|------------|---------------------|-----------------------|
| action     | int         |     ScanningAction.SCANNING_ACTION_START enum value  |
| type         | int         |     ScanningType.SCANNING_TYPE_PERIODIC  enum value |
| period     | int ( > 0 )        |     scanning period in second |
| duty_cycle   | int ( between 0 and 100 )        |     duty cycle in % |

* Code example

Use `EventBuilder` class to build scan request : 

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.EventBuilder;

......


String request = EventBuilder.buildPeriodicScan(10 , 50).toJsonString();

boolean status = bboxIotService.getBluetoothManager().setScanStatus(request);
```

<div></div>

### Permanent scan

Scan is infinite (scan will continue until `ScanningAction.SCANNING_ACTION_STOP` API has been sent)

![scan permanent](img/scan_permanent.png)

* Json input parameters

| key        | value type    |    value / description         |
|------------|---------------------|-----------------------|
| action     | int         |     ScanningAction.SCANNING_ACTION_START enum value  |
| type     | int         |     ScanningType.SCANNING_TYPE_PERMANENT  enum value |

* Code example

Use `EventBuilder` class to build scan request : 

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.EventBuilder;

......


String request = EventBuilder.buildPermanentScan().toJsonString();

boolean status = bboxIotService.getBluetoothManager().setScanStatus(request);
```

## Stop scanning

To stop scanning, call `boolean setScanStatus(String request)` with `ScanningAction.SCANNING_ACTION_STOP` scan type.

You can build this request with `EventBuilder.buildStopScan()` method :

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.EventBuilder;

......

String request = EventBuilder.buildStopScan().toJsonString();

boolean status = bboxIotService.getBluetoothManager().setScanStatus(request);
```

<div></div>

## Get scan state

Retrieve scan status with `boolean isScanning()` API : 

```
if (bboxIotService.getBluetoothManager().isScanning()) {
	// currently scanning
}
else {
	// not scanning
}

```

## Get scanning list

The scanning list featuring all BboxIoT supported device found on Bluetooth network.

Retrieve scanning list with `String getScanningList()` API giving a json string, you can parse with `Map<String, BluetoothSmartDevice> IotEvent.parseScanningList(String request)` class :

```
String request = bboxIotService.getBluetoothManager().getScanningList();

Map<String, BluetoothSmartDevice> scanningList = IotEvent.parseScanningList(request);
```

`Map<String, BluetoothSmartDevice>` features bluetooth device uid in key and `BluetoothSmartDevice` for the value


<i>Note : if device is not supported by BboxIoT library it will not show in scanning list</i>

## Clear scanning list

Call `void clearScanningList()` to clear scanning list

```
bboxIotService.getBluetoothManager().clearScanningList();
```

## Bluetooth scan event

If you want to catch incoming Bluetooth scan status change and new discovered device, you have to register to Bluetooth scan event with `String registerEvents(String request, IBluetoothEventListener listener)`.<br/>
Arguments are : 

* `String request` 

This is JSON string request featuring a set of `EventRegistration` element. `EventRegistration` is an enum which contains all registration types, a client can registrate to.<br/>


* `IBluetoothEventListener listener` 

This is a listener whose callback will be called on each event pushed by BboxIoT service

<div></div>

* example for subscription to Bluetooth scan event ( scan status + device discovery) :

```
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.IBluetoothEventListener;
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.EventBuilder;
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.IGenericEvent;
import fr.bouyguestelecom.tv.bboxiot.protocol.bluetooth.events.impl.BluetoothStateEvent;
......

IBboxIotService service = .... ;
......

Set<EventRegistration> registrationSet = new HashSet<>();
registrationSet.add(EventRegistration.REGISTRATION_SCANNING);

String request = EventBuilder.buildRegistration(registrationSet).toJsonString();

bboxIotService.getBluetoothManager().registerEvents(request, new IBluetoothEventListener.Stub() {

	public void onEventReceived(int type, int topic, String event) {

		IGenericEvent genericEvent = IotEvent.parse(event);

		if (genericEvent != null) {

			if (genericEvent instanceof ScanStatusChangeEvent) {

				ScanStatusChangeEvent btEvent = (ScanStatusChangeEvent) genericEvent;

				if (btEvent.getAction() == ScanningAction.SCANNING_ACTION_START) {
					// bluetooth scan has started
				} else {
					// bluetooth scan has been stopped
				}
			}
			else if (genericEvent instanceof ScanItemEvent) {

				ScanItemEvent btEvent = (ScanItemEvent) genericEvent;

				//this is the new device discovered
				BluetoothSmartDevice = btEvent.getItem();
			}
		}
	}
});

```

You will notice that we use `EventBuilder` class to build registration JSON event which take a Set of `EventRegistration` as input parameter. You can add as much `EventRegistration` entries as you want if you want to register to other registration types.

Event is parsed with `IGenericEvent IotEvent.parse(String event)` which will give you an interface you can cast to whichever Event you are interested in.

<div></div>

### JSON Event / Request details

* topic used is 1 (TOPIC_SCAN)

### Scan status event 

* event details

| key        |   value type   |       description           |
|------------|-----------|--------------------|
| topic      |  int  | event topic set to  1 (TOPIC_SCAN)   |
| type       |   int     | event type set to  4 (EVENT_INCOMING)   |
| event_id   |    string   | event unique identifier    |
| data       |    object   | request data   |

* event data details

| key        |  value type    |    description         |
|------------|-----------|---------------------|
| type      |   int | scan registration type set to 2 (SCAN_EVENT_STATUS_CHANGE)   |
| action      |   int | scan action (SCANNING_ACTION_START or SCANNING_ACTION_STOP)   |

* example : scan start event

```
{
	"topic": 1,
	"type": 4,
	"event_id": "3m4viersqtv4fw3c5d61",
	"data": {
		"type": 2,
		"action": 1
	}
}
```

* example : scan stop event

```
{
	"topic": 1,
	"type": 4,
	"event_id": "jjdltvoph2uwg7k290i2",
	"data": {
		"type": 2,
		"action": 2
	}
}
```

<div></div>

#### New device discovered event

* event details

| key        |   value type   |       description           |
|------------|-----------|--------------------|
| topic      |  int  | event topic set to  1 (TOPIC_SCAN)   |
| type       |   int     | event type set to  4 (EVENT_INCOMING)   |
| event_id   |    string   | event unique identifier    |
| data       |    object   | request data   |

* event data details

| key        |  value type    |    description         |
|------------|-----------|---------------------|
| type      |   int | scan registration type set to 1 (SCAN_EVENT_NEW_DEVICE_DISCOVERED)   |
| items      |   object | bluetooth smart device json object   |

* example

```
{
	"topic": 1,
	"type": 4,
	"event_id": "ppzeqbf02bmapntf0u8x",
	"data": {
		"type": 1,
		"items": {
			"deviceUuid": "bt78A5045A9E78",
			"genericDevice": {
				"manufacturerName": "BeeWi",
				"productName": "BeeWi SmartClim",
				"smartFunctions": ["temperaturehumidity"]
			},
			"txPowerOneMeter": -63,
			"deviceUp": true,
			"lastActivityTimestamp": 1449084865713,
			"manufacturerData": [13, 0, 5],
			"deviceName": ["BeeWi SmartClim"],
			"deviceMode": "Connection",
			"deviceAddress": "78:A5:04:5A:9E:78"
		}
	}
}
```