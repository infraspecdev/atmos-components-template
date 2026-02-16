
  # Stack config (in your stacks repo)
  components:
    terraform:
      for ALB logs
      s3-bucket/alb-logs:
        component: s3-bucket
        vars:
          bucket_name: "my-alb-logs"
          lifecycle_rules:
            - id: expire-old-logs
              enabled: true
              expiration_days: 90


      s3-bucket/cloudtrail:
        component: s3-bucket
        vars:
          bucket_name: "my-cloudtrail-logs"
          lifecycle_rules:
            - id: archive
              enabled: true
              transition:
                - days: 30
                  storage_class: GLACIER

      # ALB read from s3-bucket/alb-logs trough remote state
      alb:
        vars:
          alb_name: "my-alb"
          access_logs_s3_bucket_component_name: "s3-bucket/alb-logs"

whole point of Atmos — small, independent, reusable components wired together through configuration, not through code nesting.