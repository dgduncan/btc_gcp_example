# output "organization_id" {
#   value = google_organization.treasury_blue_org.id
# }

# output "project_id" {
#   value = google_project.fec_project.project_id
# }

output "bucket_state_name" {
  value = google_storage_bucket.state.name
}