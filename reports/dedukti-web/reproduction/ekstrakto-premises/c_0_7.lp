require open Logic.Zenon.FOL Logic.Zenon.zen trace.trace;
symbol delta : ϵ (¬ (member element_of_b bb)) → ϵ (∀ (λ X1, (member X1 bb) ∨ (¬ (member X1 b)))) → ϵ (member element_of_b b) → ϵ ⊥;
