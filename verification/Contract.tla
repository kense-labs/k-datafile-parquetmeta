---- MODULE Contract ----
\* sync: 6c99ebdc84532fb9e7f64141612297eaadd5bd48
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6c99ebd
\* anchor accepted: verification/model.k:5@6c99ebd
\* anchor post: verification/model.k:5@6c99ebd
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6c99ebd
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
