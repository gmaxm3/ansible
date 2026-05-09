# Requirements
OS Family:
  - Ubuntu 20.04 (x86, arm64)
  - Ubuntu 22.04 (x86, arm64)

# tags
```yaml
  - zabbix_agent         # all playbook
```

# Info 
- Роль готова тільки для вищевказаних операційних систем.
- Роль по замовчуванню ставить zabbix-agent2
- Якщо на хості встановлений zabbix-agent, роль його видалить та поставит zabbix-agent2

Змінено принцип додавання метадати з
```yaml
zabbix_agent_monitoring_httpd: true
zabbix_agent_monitoring_dogrelay: true
```
на 
```yaml
zabbix_agent_metadata_list:
  - apache_ubuntu
  - dogrelay
```
Політика найменування хостів в zabbix:
- PROD - вказуєм тільки датацентр (по замовчуванню вважаєм що всі хости без env належать до prod)
- SANDBOX | TOOLS - вказуєм env + датацентр
- Якщо буде потрібно добавляти назву "проекта"  -  вказуєм env + датацентр + проект. (по замовчуванню вважаєм що всі  хости належать до ys)

```yaml
# SANDBOX
clickhouse-1a.sandbox.aws
 
# TOOLS
clickhouse-1a.tools.aws
 
#PROD
clickhouse-1a.aws
 
#DigitalOcean
ipa-1.digitalocean
ipa-1.sandbox.digitalocean
 
#ServersCom
vp-ams-620.servercom
sc-r-ams3-2.servercom
sc-r-ams3-2.sandbox.servercom
 
#Проект
vp-ams-620.servercom.rg
ipa-1.sandbox.digitalocean.rg
clickhouse-1a.tools.aws.rg
```

Перед додаваням якось сервісу для моніторинга, переконайтесь що відповідні файли та кроки існують в роль

Якщо потрібно додати моніторинг доставки логів до gryalog, додаємо в group_vars/host_vars чи за потреби в all.yml
```yaml
zabbix_agent_monitoring_creds_vault_path:
  - 'services/data/graylog/sandbox'
zabbix_agent_monitoring_graylog_url: "{{ zabbix_monitoring['graylog_url'] }}"
zabbix_agent_monitoring_graylog_token: "{{ zabbix_monitoring['graylog_zabbix_user_token'] }}"
zabbix_agent_graylog_query: "source%3A+$(hostname -s)" # запит, по якому потрібно шукати дані в graylog
zabbix_agent_graylog_time_range: "today" # час за який потрибно перевірити
zabbix_agent_graylog_delivery_check:
  - name: "apache_error.log"
    graylog_stream_id: "641480469e6f2635aed6c7df" # id stream в graylog
    log_file_path: "/var/log/apache2/error.log" # шлях де знаходиться лог файл

# Також, не забути додати сервіс до моніторінгу (для автоматичного додавання темплейту до хоста):
zabbix_agent_metadata_list:
  - graylog_delivery_check
```
