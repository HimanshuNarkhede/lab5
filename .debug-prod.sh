export ARM_SUBSCRIPTION_ID="241e3e1b-c66a-488d-b211-a67d432bb854"

export TF_VAR_application_name="network"
export TF_VAR_environment_name="prod"

export BACKEND_RESOURCE_GROUP="rg-terraform-state-prod"
export BACKEND_STORAGE_ACCOUNT="stcf157yi52t"
export BACKEND_CONTAINER="tfstate"
export BACKEND_KEY="$TF_VAR_application_name-$TF_VAR_environment_name"

terraform init\
        -backend-config="resource_group_name=${BACKEND_RESOURCE_GROUP}"\
        -backend-config="storage_account_name=${BACKEND_STORAGE_ACCOUNT}"\
        -backend-config="container_name=${BACKEND_CONTAINER}"\
        -backend-config="key=${BACKEND_KEY}"\
        -reconfigure

terraform $*

rm -rf .terraform