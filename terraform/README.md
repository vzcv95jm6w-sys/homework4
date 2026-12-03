# Terraform: уровень 6

Создаю сеть hw-network
подсеть hw-subnet (10.0.1.0/24)
Потом группу безопасности hw-sg (пускает SSH) и прерываемую ВМ hw-vm с Ubuntu 24.04.

# Перед всем

Нужны Terraform, yc (после `yc init`) и зеркало Яндекса в `~/.terraformrc`.
SSH-ключ берётся из `~/.ssh/id_ed25519.pub`.

```sh
export YC_TOKEN=$(yc iam create-token)
export YC_CLOUD_ID=$(yc config get cloud-id)
export YC_FOLDER_ID=$(yc config get folder-id)
```

# Команды:

```sh
terraform init     # скачавает провайдер Яндекса
terraform plan     # посмотреть, что будет создано
terraform apply    # создать
terraform destroy  # удалить всё
```