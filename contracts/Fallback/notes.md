## GOAL
 - Claim Ownership of Contract
 - Reduce its balance to 0

## By Analyze we can find a vulnerbility in receive() function
 - In receive "require(msg.value > 0 && contributions[msg.sender] > 0);"
 - So if we contribute 1 wei and call receive function with value greater 0 then we will become Ownership

## NOTE:
### Receive:
 - The receive function is executed when the contract receives Ether without any data attached.
 - It must be marked as external and payable to allow Ether transfers.
 - Because it handles simple Ether transfers, receive() is more gas-efficient than fallback().


### POC
-  Open browser inspect and type "instance" we will get a address
-  Copy the instance address
- Type contract.owner() to see the real owner before exploid
- Open Remix click deploy and in add address add the instance address
- Send 1 wei for contributions
- Now Click Low Level Data and call it recieve function will be triggered and now you can see the owner again in inspect
- Final withdraw the eth as we are owner now
