---- MODULE Contract ----
\* sync: 893d5b9804c9eee12b0f23b60513c40c855fc504
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@893d5b9
\* anchor accepted: verification/model.k:6@893d5b9
\* anchor post: verification/model.k:6@893d5b9
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,5,6}
Observed == {3,4,5,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@893d5b9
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
