## Background

### Glossary

* <b>scanning</b> : device discovery process used to look around all devices broadcasting information frames (and ready to be associated/connected)
* <b>association</b> : reference a specific device in local database, it is the pairing process
* <b>connection</b> : establish a connection between host and device, to be able to control it and retrieve informations from it
* <b>push</b> : a push call send a specific value to a device property (for instance, a push on "switch" type for property name "onoff" with "true" as value will set the device state to "true")
* <b>pull</b> : a pull call asks the device to get the current value of a specific property
* <b>monitor</b> : a monitor call is a listener registration for a client. When you register a monitor for a specific property, you will ne notified of all changes for this specific property.
* <b>disassociation</b> : delete a device from the association list. Once this is done, you have to call "association" if you want to control the device again.

### Functionnal description

* In order to control your device (eg set a property value or get a sensor value), you need to <b>connect</b> to it.

* In order to connect to your device, you must have <b>associated</b> it before. <b>Association</b> is a process done only once, in order to keep the device in memory. When you restart Bbox IoT service or reboot the box, all your associated devices are retrieved from local database.

### Association

An association is a Bluetooth connection followed by a call to store device in local database to be able to see it in association list. Association list is the list of all the device you have associated before. Devices in associating list are not necessary connected and not necessary visible on bluetooth network.

![association](img/association.png)

To be able to receive events, client must register to association listeners (cf Api Guide)

### Connection

You can only connect to devices you have already associated before (device in association list). The connection is like the association bu without the call to store the device in local database : 

![connection](img/connection.png)

Like association, client must register to association listeners in order to reeive connection events (cf Api Guide)

### Bluetooth connection object

Association list is composed of `BluetoothConnection` object. When client register to association listener, a `BluetoothConnection` is given in each callback called :

![BtConnection](img/BtConnection.png)

### SmartType / SmartProperties

Each device has one or more functionnalities featured by object called `SmartType`. One `SmartType` functionnality can have one or many properties featured by `SmartProperty` objects.

### Manage device

  * To send a value to a specific property, use [Push](#Push) api.
  * To retrieve a value from a specific property, use [Pull](#Pull) api.
  * To be notified of property value change for a specific property, use [Monitor](#Monitor) api.

## Binding to Bbox IoT Service

Create a binding to `"fr.bouyguestelecom.tv.bboxiot.main"` : 

```
//create intent
Intent intent = new Intent();
intent.setComponent(new ComponentName("fr.bouyguestelecom.tv.bboxiot.main", 
	"fr.bouyguestelecom.tv.bboxiot.main.IotService"));

ServiceConnection mServiceConnection = new ServiceConnection() {

	@Override
	public void onServiceConnected(ComponentName componentName, IBinder service) {

		Log.i(TAG, "Service IoT has connected");

		//get api wrapper
		iotService = IBboxIotService.Stub.asInterface(service);

	}

	@Override
	public void onServiceDisconnected(ComponentName componentName) {

		Log.i(TAG, "Service IoT has disconnected");

	}
};

boolean isBound = getApplicationContext().bindService(intent, 
	mServiceConnection, 
	Context.BIND_AUTO_CREATE);

```
