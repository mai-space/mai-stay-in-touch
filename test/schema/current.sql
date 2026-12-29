-- schemaVersion 2
---
CREATE TABLE "contact_events" ("id" TEXT NOT NULL, "person_id" TEXT NOT NULL, "kind" INTEGER NOT NULL, "at" INTEGER NOT NULL, "suggestion_id" TEXT NULL, "deleted" INTEGER NOT NULL DEFAULT 0 CHECK ("deleted" IN (0, 1)), "hub_hlc" INTEGER NOT NULL DEFAULT 0, "hub_node" TEXT NOT NULL DEFAULT '', PRIMARY KEY ("id"));
---
CREATE TABLE "daily_suggestions" ("id" TEXT NOT NULL, "day" TEXT NOT NULL, "person_id" TEXT NOT NULL, "status" INTEGER NOT NULL, "created_at" INTEGER NOT NULL, "profile_id" TEXT NOT NULL DEFAULT '', "hub_hlc" INTEGER NOT NULL DEFAULT 0, "hub_node" TEXT NOT NULL DEFAULT '', PRIMARY KEY ("id"));
---
CREATE TABLE "family_contacts" ("id" TEXT NOT NULL, "name" TEXT NOT NULL, "shared_by" TEXT NOT NULL, "deleted" INTEGER NOT NULL DEFAULT 0 CHECK ("deleted" IN (0, 1)), "created_at" INTEGER NOT NULL, "hub_hlc" INTEGER NOT NULL DEFAULT 0, "hub_node" TEXT NOT NULL DEFAULT '', PRIMARY KEY ("id"));
---
CREATE TABLE "family_events" ("id" TEXT NOT NULL, "family_contact_id" TEXT NOT NULL, "profile_id" TEXT NOT NULL, "kind" INTEGER NOT NULL, "at" INTEGER NOT NULL, "deleted" INTEGER NOT NULL DEFAULT 0 CHECK ("deleted" IN (0, 1)), "hub_hlc" INTEGER NOT NULL DEFAULT 0, "hub_node" TEXT NOT NULL DEFAULT '', PRIMARY KEY ("id"));
---
CREATE TABLE "hub_accounts" ("id" INTEGER NOT NULL, "json" TEXT NOT NULL, PRIMARY KEY ("id"));
---
CREATE TABLE "hub_records" ("space_id" TEXT NOT NULL, "collection" TEXT NOT NULL, "key" TEXT NOT NULL, "rev" INTEGER NOT NULL DEFAULT 0, "pushed_hlc" INTEGER NOT NULL DEFAULT 0, PRIMARY KEY ("space_id", "collection", "key"));
---
CREATE TABLE "hub_spaces" ("space_id" TEXT NOT NULL, "app" TEXT NOT NULL, "kind" TEXT NOT NULL, "family_id" TEXT NULL, "cursor" INTEGER NOT NULL DEFAULT 0, PRIMARY KEY ("space_id"));
---
CREATE TABLE "local_settings" ("key" TEXT NOT NULL, "value" TEXT NOT NULL, PRIMARY KEY ("key"));
---
CREATE TABLE "people" ("id" TEXT NOT NULL, "system_id" TEXT NULL, "name" TEXT NOT NULL, "phone" TEXT NULL, "whatsapp" INTEGER NOT NULL DEFAULT 1 CHECK ("whatsapp" IN (0, 1)), "importance" INTEGER NULL, "paused_until" INTEGER NULL, "note" TEXT NULL, "archived" INTEGER NOT NULL DEFAULT 0 CHECK ("archived" IN (0, 1)), "created_at" INTEGER NOT NULL, "updated_at" INTEGER NOT NULL, "profile_id" TEXT NOT NULL DEFAULT '', "family_contact_id" TEXT NULL, "hub_hlc" INTEGER NOT NULL DEFAULT 0, "hub_node" TEXT NOT NULL DEFAULT '', PRIMARY KEY ("id"));
---
CREATE TABLE "profiles" ("id" TEXT NOT NULL, "name" TEXT NOT NULL, "short" TEXT NOT NULL DEFAULT '', "color" TEXT NOT NULL DEFAULT '', "kind" TEXT NOT NULL DEFAULT 'adult', "user_id" TEXT NULL, "extra" TEXT NOT NULL DEFAULT '{}', "deleted" INTEGER NOT NULL DEFAULT 0 CHECK ("deleted" IN (0, 1)), "created_at" INTEGER NOT NULL, "hub_hlc" INTEGER NOT NULL DEFAULT 0, "hub_node" TEXT NOT NULL DEFAULT '', PRIMARY KEY ("id"));
---
CREATE INDEX idx_contact_events_person ON contact_events (person_id, at);
---
CREATE INDEX idx_daily_suggestions_day ON daily_suggestions (day, created_at);
---
CREATE INDEX idx_family_events_contact ON family_events (family_contact_id, at);
---
CREATE INDEX idx_people_profile ON people (profile_id);
---
CREATE INDEX idx_people_system ON people (system_id);
