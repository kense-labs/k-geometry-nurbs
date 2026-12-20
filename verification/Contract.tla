---- MODULE Contract ----
\* sync: 586a46b6fb5817d7a8f35eedceb1634a6ece9ec0
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@586a46b
\* anchor accepted: verification/model.k:5@586a46b
\* anchor post: verification/model.k:5@586a46b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {7,8,11,12}
Observed == {7,8,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@586a46b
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
