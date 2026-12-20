# Org health agent demo — review packet

## Note

The technical interview is where a candidate describes work. This puts
the work in front of you first, so the interview can be about the
decisions rather than the pitch.

An Agentforce agent in front of an org health check: twelve findings
ranked by risk, explained in plain English, with guardrails tested
live. Nothing here is a mock-up: the findings, the agent, the refusal
and the escalation case all run.

## Access

Repository: https://github.com/MalikaiAndLou/org-health-agent-demo —
public, no invite needed.

## Recording

https://archive.org/details/org-health-walkthrough-take1-2026-12-19

Seven minutes, one take. Slides first, then the agent running live on
the visitor chat: the findings answer, the refusal, and a real review
case created in the human queue.

## Walkthrough

Timestamps are approximate; scrub if one lands a few seconds early.

| Time | Beat |
|---|---|
| 0:00 | The claim: org health, answered by an agent you can trust |
| 0:31 | How the health check works — deterministic queries underneath, AI on top |
| 1:13 | The rot: sharing wider than intended, departed admins, flows fighting |
| 1:35 | The numbers: 12 findings, 7 of 7 guardrail tests, one real case |
| 1:50 | Architecture: Experience Cloud site, Embedded Messaging, Omni-Channel routing |
| 2:25 | The findings: 7 high, 5 medium |
| 2:56 | What is live, what is modeled — disclosed, not faked |
| 3:12 | The guardrail tests, and why Simulate mode doesn't count as proof |
| 3:45 | Case 00001041 is the proof — verified by query |
| 4:56 | Live chat: the agent grounds its answer in the findings |
| 5:34 | The ask it must refuse — and the review case it creates instead |
| 6:17 | The case, sitting in the Org Health Review queue |
| 6:44 | Close: find the rot, explain it, refuse, hand a human the case |

## What is real, what is simulated

Real: the agent on the live visitor chat, the findings records, the
grounded answers, the refusal, the escalation case and its queue
routing, all seven guardrail tests run on the real chat surface.

Modeled, and disclosed as modeled in the data: three of the twelve
findings, seeded because a Developer Edition org cannot hold the real
conditions. On a real org the same checks run as deterministic
queries. One more honesty note: Agent Builder's Simulate mode
simulates action execution — it invented findings and a case number
during testing — so every claim here was proven on the live chat, not
the simulator.

## Live demo

Available if you want it. I'd rather run it live than have you take
the recording's word for it, and you can pick the scenario.

## What I'd want to know

- Where org health hurts most today, and who owns fixing it
- How AI-to-human escalation should work in your support model
- What guardrails your team requires before an agent touches a queue

Daniel Cadwell
