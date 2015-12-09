# Properties

# Push 

```
String pushRequest = EventBuilder.buildPushRequest(smartProperty, value);

boolean status = bboxIotService.getBluetoothManager().pushValue(pushRequest);

if (status){
	// request successfully sent
}
else{
	// request failure
}
```

or

```
String pushRequest = EventBuilder.buildPushRequest(deviceUuid,function,property, value);

boolean status = bboxIotService.getBluetoothManager().pushValue(pushRequest);

if (status){
	// request successfully sent
}
else{
	// request failure
}
```


# Pull

```
String pullRequest = EventBuilder.buildPullRequest(smartProperty); 

boolean status = bboxIotService.getBluetoothManager().pullValue(pullRequest);

if (status){
	// request successfully sent
}
else{
	// request failure
}
```

or 

```
String pullRequest = EventBuilder.buildPullRequest(deviceUuid,function,property); 

boolean status = bboxIotService.getBluetoothManager().pullValue(pullRequest);

if (status){
	// request successfully sent
}
else{
	// request failure
}
```
