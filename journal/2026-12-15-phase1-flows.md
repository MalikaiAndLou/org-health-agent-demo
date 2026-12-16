# Phase 1 Flows - 2026-12-15
## Built and active
- DEMO-DEFECT Case Status A (Working), trigger order 1
- DEMO-DEFECT Case Status B (Escalated), trigger order 2 - B runs last and wins
- DEMO-DEFECT Faulting Flow (after-save, no fault path)
## Catch designed in
- Unhandled record-triggered fault rolls back the triggering save, so all defect Flows have narrowed entry conditions (Subject contains DEMO aging / DEMO FAULT TEST). Normal Cases untouched.
## Proof
- DEMO FAULT TEST Case: save rolled back, error named the Flow, fault email received (demo/img/flow-fault-error.png, flow-fault-email.png)
- Plain case saved clean as Case 00001035, Status New, then deleted - agent escalation path safe
- DEMO aging case 0: edited Priority only, Status came back Escalated
- Trigger Explorer screenshot demo/img/flow-trigger-explorer-case.png
## Next
Phase 2: Health_Finding__c + 12 findings (run sheet ready)
