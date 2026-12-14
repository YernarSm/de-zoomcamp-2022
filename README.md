# Data Engineering Zoomcamp 2022

Practice repo for the [DataTalksClub DE Zoomcamp](https://github.com/DataTalksClub/data-engineering-zoomcamp).

## Week 1 — Docker, Terraform, SQL
- **Terraform** (written from scratch): GCS bucket + BigQuery dataset, auth via ADC (no service-account keys)
- **Docker Compose**: PostgreSQL 16, credentials in `.env`, port bound to localhost only
- **Ingestion**: 1.37M NYC taxi trips loaded with `COPY` in ~4 s
- **SQL**: answers in [`01-docker-terraform/sql`](01-docker-terraform/sql)

### Learned
- Sargable filters: `col::date = ...` scans the whole index; half-open range `>= ... AND < ...` uses Index Cond — 19x lower cost
- Terraform drift: deleted bucket manually -> `plan` shows `+ create`, `apply` restores it
- `numeric` for money, not `float`

### Run
    cd 01-docker-terraform/terraform && cp terraform.tfvars.example terraform.tfvars
    terraform init && terraform apply
    cd ../docker && cp .env.example .env && docker compose up -d
