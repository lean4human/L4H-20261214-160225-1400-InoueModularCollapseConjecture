-- trureturing-ref: 04c53621a4c76b45256f557d3bdc5849ed72c8b7
import Target
import D5.S3.Analysis.MeasureTheory.InoueModularCollapseRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Analysis.MeasureTheory.InoueModularCollapseRefutation.result
  intro Q _ _ _ _ _ mul hq hm μ hr j hp hj a
  rcases hq with ⟨hcont, hleft, hright⟩
  exact h Q mul hcont hleft hright hm μ hr j hp hj a
