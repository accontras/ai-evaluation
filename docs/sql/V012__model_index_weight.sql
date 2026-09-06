-- V012: eval_model_index 增加指标级权重
-- 背景: TreeAggregator.aggregateLeaf 此前误用 stage.weight 给每个指标加权，
--       所有指标共享同一权重，weighted_avg 在数学上退化为算术平均（见 03d 清欠实录）。
-- 语义: weight 为 null 时等权(100)，weighted_avg 还原为算术平均——行为向后兼容。
ALTER TABLE eval_model_index
    ADD COLUMN weight INT NULL COMMENT 'LEAF聚合指标权重(默认100,null=等权)';
