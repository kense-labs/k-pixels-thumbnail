---- MODULE Contract ----
\* sync: 51d8c1d18ff8770ead89ca4ef72412b2685320f4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@51d8c1d
\* anchor accepted: verification/model.k:5@51d8c1d
\* anchor post: verification/model.k:5@51d8c1d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,4,7,8}
Observed == {3,4,7,8}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@51d8c1d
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
