--liquibase formatted sql

--changeset platform:add-inbox-recipient-created-index
--comment: Index inbox notifications by recipient and creation time
create index idx_inbox_notification_recipient_created
    on public.inbox_notification (recipient_id, created_at);

--rollback drop index public.idx_inbox_notification_recipient_created;
