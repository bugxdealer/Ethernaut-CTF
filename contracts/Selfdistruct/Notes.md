##### Self Distruct
selfdestruct is a Solidity built-in that maps to the EVM's SELFDESTRUCT opcode (0xFF). In its original form it did three things in one atomic call:

- Sent all of the contract's ETH to a recipient address.
- Deleted the contract's bytecode from state.
- Cleared all of the contract's storage.
- Think of a building demolition: empty the safe, then level the building so the foundation, blueprints, and even the address vanish from the map.
- The Cancun upgrade (March 2024) changed the ending. Now the crew just empties the safe and leaves - the building stays standing.


#### How it Work
1. Deploy VulnerableEtherGame  (no ETH needed)

2. Call deposit() 6 times      (send 1 ETH each time)
   → Game balance = 6 ETH

3. Deploy selfDestructAttack    ← send 1 wei here during deploy
   → Attacker holds 1 wei

4. Call attack(gameContractAddress)
   → Game balance = 6.000000000000000001 ETH

5. Try deposit() one more time  (send 1 ETH)
   → balance = 7.000000000000000001 ETH
   → winner is NEVER set ❌

6. Game is broken forever 💀


#### Golden Rule
- The fix here is beautifully simple: Never rely on address(this).balance to drive conditional logic. Always track user deposits with an internal tally.


##### Quick Reference Checklist
Use this before deploying any contract that handles ETH:
 - No address(this).balance in conditional logic - use an internal accounting variable
 - No exposed selfdestruct call - if retained, must be protected by multi-sig or role-based access
 - No delegatecall to untrusted or upgradeable addresses - validate bytecode hash, not just address
 - Emergency stop uses Pausable pattern - not selfdestruct (post-Cancun kill-switch is broken)
 - Upgrade pattern uses proxy (UUPS/Transparent/Diamond) - not CREATE2 + selfdestruct
 - If using CREATE2: store and re-validate extcodehash before each sensitive call to deployed contracts
 - Compiler warning check: run solc --strict-assembly or check for TypeChecker: selfdestruct deprecation warning in build output
 - Audit delegatecall paths: trace every possible delegatecall target for reachable selfdestruct opcodes