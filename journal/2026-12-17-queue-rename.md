# 2026-12-17 — The Queue Rename: Org_Health_Review

Last night's source retrieve exposed a name problem: Queue:Org_Health_Review
could not be found, even though the queue existed and worked. Its saved name
was Health_Finding_c_Read_View_All_Rec. During the fast Step 2 creation on
Dec 16, a fragment of the permission set's object-settings text —
"Health_Finding__c: Read + View All Records" — landed in the queue's name
fields instead of Org Health Review. The queue was fine. The name was wrong.

Why one wrong name mattered, two ways:

1. The escalation Flow's Get Review Queue element looks up the Group record
   by DeveloperName equals Org_Health_Review. On a real chat surface that
   lookup would have found nothing, and the one write the agent is allowed
   to make — the human-review Case — would have faulted.
2. Source control could not retrieve the queue, so the repo did not match
   the org. A demo you cannot rebuild from source is a demo you cannot
   defend.

The fix, this morning: Setup, Queues, edit the misnamed queue. Label set to
Org Health Review, Queue Name set to Org_Health_Review. Supported object
stayed Case only, the description stayed as written, and membership was
confirmed — Daniel Barker, which is me in this org. Verified on the Setup
page.

No other changes were needed, and that is worth recording: the Flow had
referenced Org_Health_Review all along. The queue was the only thing out
of step, and the agent only ever reaches the queue through the Flow.

Proof it worked, this afternoon: the retrieve that failed last night —
sf project retrieve start -m Queue:Org_Health_Review — now succeeds, and
Org_Health_Review.queue-meta.xml sits in force-app/main/default/queues.
Verified by command output, not by the page. Same rule as everything else
in this build.

Lesson: names are contracts. Anything keyed on a DeveloperName — a Flow
lookup, a retrieve, a script — is only as good as the name actually saved.
One paste slip in a create screen breaks every consumer silently, and it
stays silent until somebody runs the thing for real.
