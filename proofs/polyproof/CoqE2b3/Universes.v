Set Printing Universes.

Polymorphic Definition chooseLeft@{i j}
    (A : Type@{i}) (B : Type@{j}) (a : A) (_ : B) : A := a.

Polymorphic Definition strict@{i j | i < j} : Type@{j} := Type@{i}.

Polymorphic Definition strictUse@{i j | i < j} : Type@{j} := strict@{i j}.

Fail Polymorphic Definition swapped@{i j | i < j} : Type@{i} := strict@{j i}.
Fail Polymorphic Definition wrongInstance@{i} : Type@{i} := strict@{i i}.
Fail Polymorphic Definition droppedBound@{i j | } : Type@{j} := Type@{i}.

Print chooseLeft.
Print strict.
Print strictUse.
