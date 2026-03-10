This docker container contains:
- android platform tools
- samsung remote debug bridge

These tools enable remote debug in samsung remote test lab.
You can forward ports and inspect remote web page using this tool from `chrome://inspect`.

Usage
===

Build container image
``` 
./build-docker-image.sh
```

Run remote debug bridge (connects to host network)
``` 
./samsung-rdb.sh
```

Start remote debug connection in samsung remote test lab

Remote debug connection to remote samsung device should be visible in:
``` 
chrome://inspect
```

