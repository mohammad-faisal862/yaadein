BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "then_now_photo" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "thenImage" text NOT NULL,
    "thenYearLabel" text NOT NULL,
    "thenAuthor" text NOT NULL,
    "thenLicence" text NOT NULL,
    "thenSourceUrl" text NOT NULL,
    "nowPhotoPath" text,
    "nowAuthorNickname" text,
    "permissionConfirmed" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "then_now_place_idx" ON "then_now_photo" USING btree ("placeId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "then_now_photo"
    ADD CONSTRAINT "then_now_photo_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yaadein
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yaadein', '20261219171509218-then-now-photos', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219171509218-then-now-photos', "timestamp" = now();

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
