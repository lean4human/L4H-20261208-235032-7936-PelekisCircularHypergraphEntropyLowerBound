-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S3.Entropy.Hypergraphs.CircularOrientationEntropyLowerBound

theorem wishpool_solution : wishpool_target_prop := by
  intro r hr
  refine ⟨D5.S3.Entropy.Hypergraphs.CircularOrientationEntropyLowerBound.K r, ?_⟩
  intro n hn
  exact D5.S3.Entropy.Hypergraphs.CircularOrientationEntropyLowerBound.whole_theorem_one_two
    r n hr hn
