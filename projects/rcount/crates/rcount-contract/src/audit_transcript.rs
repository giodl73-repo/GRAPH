//! Versioned audit and replay records shared by the native and browser verifiers.

use crate::{AuditAlgorithmDecision, RationalValue};
use serde::{Deserialize, Serialize};

pub const RCOUNT_AUDIT_TRANSCRIPT_VERSION: &str = "rcount-audit-transcript-v1";

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum VerificationStatus {
    Pass,
    Fail,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct CheckResult {
    pub equation_id: String,
    pub status: VerificationStatus,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub contest_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub reporting_unit_id: Option<String>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub error: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct VerificationTranscript {
    pub transcript_version: String,
    pub verifier: String,
    pub status: VerificationStatus,
    pub package_content_hash: String,
    pub manifest_content_hash: String,
    pub checks: Vec<CheckResult>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum AlgorithmReplayStatus {
    Pass,
    Fail,
    Boundary,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AlgorithmReplayStep {
    pub step_index: u32,
    pub assertion_id: String,
    pub sample_unit_id: String,
    pub statistic: RationalValue,
    pub p_value_ppm: u32,
    pub stop: bool,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub error: Option<String>,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AlgorithmReplayTranscript {
    pub run_id: String,
    pub method_id: String,
    pub status: AlgorithmReplayStatus,
    pub decision: AuditAlgorithmDecision,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub computed_decision: Option<AuditAlgorithmDecision>,
    pub steps: Vec<AlgorithmReplayStep>,
    #[serde(default, skip_serializing_if = "Option::is_none")]
    pub boundary: Option<String>,
}
