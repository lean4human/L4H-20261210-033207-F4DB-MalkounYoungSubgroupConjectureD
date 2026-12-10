-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, MalkounConjectureD.classPreserving,
    MalkounConjectureD.crossSum,
    D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation.claim,
    D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation.classPreserving,
    D5.S3.Quantum.Matrix.MalkounSubgroupLowerBoundRefutation.crossSum] using
    D5.S3.Quantum.Matrix.MalkounYoungSubgroupConjectureRefutation.result
