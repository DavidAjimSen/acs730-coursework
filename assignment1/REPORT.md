

The three AWS credential secrets are stored only in the `staging` and `prod` environments. 
The repository-level copies were deleted. 
See [evidence/secrets-scope.txt](evidence/secrets-scope.txt).
./scripts/refresh-gha-creds.sh DavidAjimSen/acs730-coursework staging prod


{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::ACCOUNT_ID:oidc-provider/token.actions.githubusercontent.com"
      },
      "Action": "sts:AssumeRoleWithWebIdentity",
      "Condition": {
        "StringEquals": {
          "token.actions.githubusercontent.com:aud": "sts.amazonaws.com",
          "token.actions.githubusercontent.com:sub": "repo:DavidAjimSen/acs730-coursework:environment:prod"
        }
      }
    }
  ]
}




aws ssm put-parameter --region us-east-1 \
  --name /assignment1/ENV/db_password \
  --type SecureString \
  --value 'placeholder-only'
