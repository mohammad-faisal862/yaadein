BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "place" ADD COLUMN "photoAssetPath" text;
ALTER TABLE "place" ADD COLUMN "photoAuthor" text;
ALTER TABLE "place" ADD COLUMN "photoLicense" text;
ALTER TABLE "place" ADD COLUMN "photoSourceUrl" text;

--
-- MIGRATION VERSION FOR yaadein
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yaadein', '20261219125336165-place_commons_photos', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219125336165-place_commons_photos', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
