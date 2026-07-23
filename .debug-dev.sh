export ARM_SUBSCRIPTION_ID="066588f0-079a-469b-8c23-44519986adaa"

export TF_VAR_application_name="network"
export TF_VAR_environment_name="dev"

export BACKEND_RESOURCE_GROUP="rg-terraform-state-dev"
export BACKEND_STORAGE_ACCOUNT="stq14z8uw2uu"
export BACKEND_CONTAINER="tfstate"
export BACKEND_KEY="$TF_VAR_application_name-$TF_VAR_environment_name"

terraform init\
        -backend-config="resource_group_name=${BACKEND_RESOURCE_GROUP}"\
        -backend-config="storage_account_name=${BACKEND_STORAGE_ACCOUNT}"\
        -backend-config="container_name=${BACKEND_CONTAINER}"\
        -backend-config="key=${BACKEND_KEY}"\
        -reconfigure

terraform $* -var-file="env/dev.tfvars"

rm -rf .terraform 