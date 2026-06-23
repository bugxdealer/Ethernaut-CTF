#### GOAL
- Claim the Ownership

#### Notes
- in Change Owner there is vulnerbility tx.origin
###### tx.origin means :
- global variable that returns the address of the original Externally Owned Account (EOA) that initiated a transaction
- So with another attacker contract we can easily change owner of the contract
