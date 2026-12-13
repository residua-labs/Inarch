require open Logic.Zenon.FOL Logic.Zenon.zen trace.trace;
symbol delta : ϵ (∀ (λ X1, ∀ (λ X2, ∀ (λ X3, (member X1 X3) ∨ ((¬ (member X1 X2)) ∨ (¬ (subset X2 X3))))))) → ϵ (subset b bb) → ϵ (∀ (λ X1, (member X1 bb) ∨ (¬ (member X1 b))));
