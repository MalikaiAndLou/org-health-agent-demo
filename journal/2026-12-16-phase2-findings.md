# 2026-12-16 - Phase 2: Health_Finding__c + 12 findings

What: Health_Finding__c deployed from source (object + 7 fields). 12 findings seeded: 7 High / 5 Medium; 9 Live in org, 3 Modeled - disclosed.

Catch: the metadata deploy created the two long-text fields with no field-level security granted to any profile, so SOQL and the Apex compiler reported the fields did not exist while the deploy said Created and a redeploy said Unchanged. FieldDefinition (Tooling API) proved all 7 fields existed with correct types. The 5 required fields were visible all along - required fields cannot take field permissions at all. Fix: Health_Finding_Access permission set granting read/edit on Plain_English_Risk__c and Recommended_Fix__c plus full object permissions, assigned to my user. Lesson: verify by query and FieldDefinition, never by deploy status.

Proof: SOQL listing returned 12 rows, HF-0000 through HF-0011, counts reconcile (7 High / 5 Medium; 9 Live / 3 Modeled).

Next: Phase 3 Org Health Advisor agent - topics, read-only findings action, human-review Case action, guardrail tests.
