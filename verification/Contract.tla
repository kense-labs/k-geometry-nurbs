---- MODULE Contract ----
\* sync: 8d3ff20cc8328cd051ac64c4b4222eca29eaf7d0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@8d3ff20
\* anchor accepted: verification/model.k:5@8d3ff20
\* anchor post: verification/model.k:5@8d3ff20
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,11,12}
Observed == {7,8,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@8d3ff20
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
