data "google_compute_default_service_account" "default" {}

resource "google_project_iam_member" "ci" {
  for_each = toset(var.ci_project_roles)

  project = var.project_id
  role    = each.value
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "service_account_iam_policy_writer" {
  role_id     = "serviceAccountIamPolicyWriter"
  title       = "Service Account IAM Policy Writer"
  description = "Permite apenas ler e gravar a policy IAM da service account em que a role é concedida."
  permissions = [
    "iam.serviceAccounts.getIamPolicy",
    "iam.serviceAccounts.setIamPolicy",
  ]
}

resource "google_project_iam_custom_role" "gateway_entry_lb" {
  role_id     = "gatewayEntryLb"
  title       = "Gateway Entry LB"
  description = "NEG serverless e certificados SSL do HTTPS LB da entrada (apex → API Gateway)."
  permissions = [
    "compute.regionNetworkEndpointGroups.create",
    "compute.regionNetworkEndpointGroups.delete",
    "compute.regionNetworkEndpointGroups.get",
    "compute.regionNetworkEndpointGroups.list",
    "compute.regionNetworkEndpointGroups.use",
    "compute.sslCertificates.create",
    "compute.sslCertificates.delete",
    "compute.sslCertificates.get",
    "compute.sslCertificates.list",
  ]
}

resource "google_project_iam_member" "ci_gateway_entry_lb" {
  project = var.project_id
  role    = google_project_iam_custom_role.gateway_entry_lb.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_pubsub_admin" {
  role_id     = "ciPubSubAdmin"
  title       = "CI Pub/Sub Admin"
  description = "Cria, altera e apaga tópicos e subscriptions e grava o IAM desses recursos."
  permissions = [
    "pubsub.subscriptions.create",
    "pubsub.subscriptions.delete",
    "pubsub.subscriptions.get",
    "pubsub.subscriptions.getIamPolicy",
    "pubsub.subscriptions.list",
    "pubsub.subscriptions.setIamPolicy",
    "pubsub.subscriptions.update",
    "pubsub.topics.attachSubscription",
    "pubsub.topics.create",
    "pubsub.topics.delete",
    "pubsub.topics.get",
    "pubsub.topics.getIamPolicy",
    "pubsub.topics.list",
    "pubsub.topics.setIamPolicy",
    "pubsub.topics.update",
  ]
}

resource "google_project_iam_member" "ci_pubsub_admin" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_pubsub_admin.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_cloud_armor" {
  role_id     = "ciCloudArmor"
  title       = "CI Cloud Armor"
  description = "Policies Cloud Armor globais (rate limit do /bff no Gateway of GKE)."
  permissions = [
    "compute.securityPolicies.create",
    "compute.securityPolicies.delete",
    "compute.securityPolicies.get",
    "compute.securityPolicies.list",
    "compute.securityPolicies.setLabels",
    "compute.securityPolicies.update",
    "compute.securityPolicies.use",
  ]
}

resource "google_project_iam_member" "ci_cloud_armor" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_cloud_armor.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_static_site_backend" {
  role_id     = "ciStaticSiteBackend"
  title       = "CI Static Site Backend Bucket"
  description = "Backend bucket + CDN do front estático (TF do web)."
  permissions = [
    "compute.backendBuckets.create",
    "compute.backendBuckets.delete",
    "compute.backendBuckets.get",
    "compute.backendBuckets.list",
    "compute.backendBuckets.update",
    "compute.backendBuckets.use",
  ]
}

resource "google_project_iam_member" "ci_static_site_backend" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_static_site_backend.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_static_site_address" {
  role_id     = "ciStaticSiteAddress"
  title       = "CI Static Site Address"
  description = "IP global do front estático (TF do web)."
  permissions = [
    "compute.globalAddresses.create",
    "compute.globalAddresses.delete",
    "compute.globalAddresses.get",
    "compute.globalAddresses.list",
    "compute.globalAddresses.use",
  ]
}

resource "google_project_iam_member" "ci_static_site_address" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_static_site_address.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_static_site_forwarding" {
  role_id     = "ciStaticSiteForwarding"
  title       = "CI Static Site Forwarding"
  description = "Forwarding rules globais do front estático (TF do web)."
  permissions = [
    "compute.globalForwardingRules.create",
    "compute.globalForwardingRules.delete",
    "compute.globalForwardingRules.get",
    "compute.globalForwardingRules.list",
    "compute.globalForwardingRules.update",
  ]
}

resource "google_project_iam_member" "ci_static_site_forwarding" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_static_site_forwarding.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_static_site_http_proxy" {
  role_id     = "ciStaticSiteHttpProxy"
  title       = "CI Static Site HTTP Proxy"
  description = "Target HTTP proxy do redirect do front (TF do web)."
  permissions = [
    "compute.targetHttpProxies.create",
    "compute.targetHttpProxies.delete",
    "compute.targetHttpProxies.get",
    "compute.targetHttpProxies.list",
    "compute.targetHttpProxies.update",
    "compute.targetHttpProxies.use",
  ]
}

resource "google_project_iam_member" "ci_static_site_http_proxy" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_static_site_http_proxy.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_static_site_https_proxy" {
  role_id     = "ciStaticSiteHttpsProxy"
  title       = "CI Static Site HTTPS Proxy"
  description = "Target HTTPS proxy do front estático (TF do web)."
  permissions = [
    "compute.targetHttpsProxies.create",
    "compute.targetHttpsProxies.delete",
    "compute.targetHttpsProxies.get",
    "compute.targetHttpsProxies.list",
    "compute.targetHttpsProxies.setSslCertificates",
    "compute.targetHttpsProxies.update",
    "compute.targetHttpsProxies.use",
  ]
}

resource "google_project_iam_member" "ci_static_site_https_proxy" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_static_site_https_proxy.id
  member  = google_service_account.ci.member
}

resource "google_project_iam_custom_role" "ci_static_site_url_map" {
  role_id     = "ciStaticSiteUrlMap"
  title       = "CI Static Site URL Map"
  description = "URL maps + invalidação CDN do front estático (TF do web)."
  permissions = [
    "compute.urlMaps.create",
    "compute.urlMaps.delete",
    "compute.urlMaps.get",
    "compute.urlMaps.invalidateCache",
    "compute.urlMaps.list",
    "compute.urlMaps.update",
    "compute.urlMaps.use",
  ]
}

resource "google_project_iam_member" "ci_static_site_url_map" {
  project = var.project_id
  role    = google_project_iam_custom_role.ci_static_site_url_map.id
  member  = google_service_account.ci.member
}

resource "google_service_account_iam_member" "ci_node_service_account_user" {
  service_account_id = data.google_compute_default_service_account.default.name
  role               = "roles/iam.serviceAccountUser"
  member             = google_service_account.ci.member
}
