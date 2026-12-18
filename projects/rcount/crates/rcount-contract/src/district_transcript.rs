//! Wire records for RCOUNT district aggregation evidence.

use crate::{CountStatus, Summary};
use serde::{Deserialize, Serialize};

pub const RCOUNT_DISTRICT_AGGREGATION_VERSION: &str = "0.1-draft";

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct DistrictAggregationCheck {
    pub equation_id: String,
    pub district_id: u32,
    pub district_label: String,
    pub source_reporting_unit_count: usize,
    pub status: String,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct DistrictTotal {
    pub district_id: u32,
    pub district_label: String,
    pub source_reporting_unit_ids: Vec<String>,
    pub summary: Summary,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct DistrictAggregationTranscript {
    pub aggregation_version: String,
    pub rcount_package_content_hash: String,
    pub rplan_plan_hash: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub rctx_context_hash: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub rctx_reference_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub rctx_crosswalk_hash: Option<String>,
    pub contest_id: String,
    pub status: CountStatus,
    pub unit_universe_hash: String,
    pub district_totals: Vec<DistrictTotal>,
    pub checks: Vec<DistrictAggregationCheck>,
}
