  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 4.24"
    }
  }
}
resource "oci_resourcemanager_stack" "test_stack" {
    compartment_id = var.compartment_id
    display_name   = "AutoApplyJob"
    config_source {
        config_source_type = "ZIP_UPLOAD"
        zip_file_uri       = var.zip_file_uri
    }
}
