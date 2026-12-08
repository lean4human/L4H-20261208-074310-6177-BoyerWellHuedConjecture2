-- trureturing-ref: 0df1cb3a6635a0965c8f659a18e9ed68d84e67a8
import Target
import Mathlib
import D5.S3.Combinatorics.Graph.Products.BoyerKuenzelLylePellicoConjectureTwoRefutation

open private rookGraph rook_alpha rook_right LeftSide RightSide MaximalColorable S T from
  D5.S3.Combinatorics.Graph.Products.BoyerKuenzelLylePellicoConjectureTwoRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hAlpha : 0 < rookGraph.indepNum := by
    rw [rook_alpha]
    decide
  have characterization : LeftSide rookGraph 3 ↔ RightSide rookGraph 3 :=
    h (Fin 3 × Fin 3) rookGraph 3 (by decide) hAlpha
  have wellHued := (characterization.mpr rook_right).2.1
  have hS : MaximalColorable rookGraph 2 S := by decide +kernel
  have hT : MaximalColorable rookGraph 2 T := by decide +kernel
  have sameOrder := wellHued 2 (by decide) S T hS hT
  have orderFive : S.card = 5 := by decide
  have orderSix : T.card = 6 := by decide
  omega
