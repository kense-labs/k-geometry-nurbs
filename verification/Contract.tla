---- MODULE Contract ----
\* sync: b4436adbd8003c2950366711b9da1eb43c140e6e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b4436ad
\* anchor accepted: verification/model.k:5@b4436ad
\* anchor post: verification/model.k:5@b4436ad
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,11,12}
Observed == {7,8,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b4436ad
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
