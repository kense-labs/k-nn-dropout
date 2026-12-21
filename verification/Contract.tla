---- MODULE Contract ----
\* sync: 72200ddc3e4eb7df0ec3127cd0b5f9a2f3bfea2f
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@72200dd
\* anchor accepted: verification/model.k:6@72200dd
\* anchor post: verification/model.k:6@72200dd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@72200dd
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
