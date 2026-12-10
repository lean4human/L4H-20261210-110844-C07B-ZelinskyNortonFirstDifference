-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Arith.Abundancy.ZelinskyNortonFirstDifference

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Arith.Abundancy.ZelinskyNortonFirstDifference.result
  intro m hm
  obtain ⟨n, hn, hdiff⟩ := h m hm
  refine ⟨n, le_trans (by decide : (1 : ℕ) ≤ 2) hn, ?_⟩
  change zelinskyNortonLength (n + 1) - zelinskyNortonLength n = m
  exact hdiff
