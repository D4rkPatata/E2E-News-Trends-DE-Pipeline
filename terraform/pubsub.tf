
resource "google_pubsub_topic" "raw_news" {
    name = "raw_news"
    project = var.project_id

    depends_on = [ google_project_service.apis_enable ]
}

resource "google_pubsub_subscription" "raw_news_sub" {
    name  = "raw_news_sub"
    topic = google_pubsub_topic.raw_news.name
    project = var.project_id
    ack_deadline_seconds = 30

    expiration_policy {
        ttl = "" # 7 days
    }
}

resource "google_service_account" "fetcher_sa"{
    account_id   = "fetcher-sa"
    display_name = "Service Account for Fetcher"
    project      = var.project_id
}

resource "google_pubsub_topic_iam_member" "fetcher_sa_pubsub_role" {
    topic = google_pubsub_topic.raw_news.name
    role  = "roles/pubsub.publisher"
    member = "serviceAccount:${google_service_account.fetcher_sa.email}"
}