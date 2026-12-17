# 2026-12-17 - Fixing the broken Get Health Findings action

## What broke

Retrieving the agent source failed: sf project retrieve start -m GenAiPlannerBundle returned RESOURCE_NOT_FOUND, naming the action c__Get_Health_Findings_179gK000002x4RW, because an input or output schema was missing.
The Get Health Findings custom action had been created BEFORE the includeFixed input was added to the Get_Health_Findings flow. The action schema is generated from the flow at creation time, and it never regenerated. Every retrieve of the planner bundle then failed on that one stale action.

## What did NOT work

1. Opening the action in Studio, re-saving the agent, committing a new version, and re-activating. The retrieve failed again with the same error.
2. Deleting the action references and definition blocks from the agent script in both subagents (Org Health Findings first, then Fix Prioritization, whose copy of the definition had NO includeFixed input at all). Necessary, but not sufficient: the broken action RECORD still lived in the org, and older agent versions still pointed at it.

## Dead ends in the UI

- Agentforce Studio has no control to unlink an action from a subagent. Salesforce says so outright in the Developer Guide: remove the references yourself with the Tooling API, then delete the action.
- The action does not appear in Setup > Agentforce Assets > Actions (the list jumps D to E to I). It is an agent-specific action, not a library asset, so there is no UI delete for it.
- Deactivating the agent does NOT unlock editing. Only opening a New Version (draft state) does.

## The diagnosis that cracked it

A Tooling API query against GenAiFunctionDefinition showed SEVEN action records in the org: FOUR copies of Get Health Findings (suffixes x4RW, x4RX, xYXb, xYXd) and three of Create Human Review Case. Every Studio save/commit mints fresh copies, one per subagent per version. The retrieve error named exactly one copy: x4RW.

## The fix, step by step

1. Described GenAiPluginFunctionDef to get the real field names: PluginId and Function (NOT FunctionId - the first query failed on that guess; describe before you query).
2. Queried GenAiPluginFunctionDef for links to the four Get records: exactly four link records, one per copy, plugin suffix matching function suffix.
3. Deleted all four link records with sf data delete record --use-tooling-api. One delete threw INVALID_CROSS_REFERENCE_KEY, but the re-query showed the record was gone anyway. Verify by query, never by a delete report alone.
4. Deleted all four GenAiFunctionDefinition records for Get Health Findings. The three Create Human Review Case records were left untouched.
5. Re-ran the bundle retrieve: SUCCEEDED for agent versions v1-v3, with no Get Health Findings actions anywhere. The poison was out.
6. BEFORE recreating, verified both flows were healthy: a FlowDefinition query showed ActiveVersionId = LatestVersionId for Get_Health_Findings and Create_Human_Review_Case. (The Flows list UI had suggested inactive; the data said active. Believe the query.) Salesforce troubleshooting guidance is explicit: recreate the action only once the wrapped flow is active with valid variables, or the new schema comes out broken too.
7. Recreated the action in a new agent version, once per subagent, from the Flow reference action (this Studio always creates a fresh copy per subagent; there is no add-existing path). Verified BOTH copies before saving: input includeFixed (Boolean, is_required False), output findingsOut (list[object], complex_data_type_name lightning__recordInfoType), flow card Status: Active.
8. Saved, committed, activated. Agent version v4.
9. Final verification: the bundle retrieve SUCCEEDED and v4 includes localActions input and output schema.json files for Get Health Findings under BOTH Org_Health_Findings (suffix xcBQ) and Fix_Prioritization (suffix xcBR), plus the Create Human Review Case schemas.

## Format notes for future me

- The retrieved .agent definition file is Base64-encoded. Select-String finds nothing in it; decode it to read it.
- Decoded, v4 shows each invocation as: Get_Health_Findings: @actions.Get_Health_Findings, with includeFixed = ... (the ellipsis means agent-populated). There is NO explicit set @variables.findingsOut line - and the never-broken Create Human Review Case invocation has no set line for caseNumberOut either. In this Studio version, outputs bind to the same-named agent variable by name. The explicit set line in the v1-era script was the older rendering.

## Lessons

1. Verify by query and by retrieved files, never by UI impressions or a tool success message.
2. When the UI has no control for something, the Tooling API usually does, and the Developer Guide documents the record surgery.
3. An agent action schema is generated from its flow at creation time. Change the flow, recreate the action.
4. Every Studio commit mints new action copies. Expect duplicates; identify the exact record an error names before deleting anything.
5. When a step fails or an item is not in the list, believe the screen the first time and pivot.

