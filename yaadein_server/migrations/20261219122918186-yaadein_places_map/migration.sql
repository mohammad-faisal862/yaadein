BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "guest_profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "nickname" text NOT NULL,
    "preferredLanguage" text NOT NULL DEFAULT 'en'::text,
    "favouriteTags" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "guest_profile_auth_user_unique_idx" ON "guest_profile" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "memory" (
    "id" bigserial PRIMARY KEY,
    "placeId" bigint NOT NULL,
    "authorProfileId" bigint,
    "authorLabel" text NOT NULL,
    "category" text NOT NULL,
    "originalLanguage" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "sourceName" text NOT NULL,
    "sourceUrl" text,
    "permission" text NOT NULL DEFAULT 'publicShare'::text,
    "tags" json NOT NULL,
    "photoPath" text,
    "isSeeded" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "memory_place_idx" ON "memory" USING btree ("placeId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "memory_translation" (
    "id" bigserial PRIMARY KEY,
    "memoryId" bigint NOT NULL,
    "language" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "memory_translation_memory_lang_unique_idx" ON "memory_translation" USING btree ("memoryId", "language");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "place" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "nameEn" text NOT NULL,
    "nameHi" text NOT NULL,
    "nameTe" text NOT NULL,
    "shortDescEn" text NOT NULL,
    "shortDescHi" text NOT NULL,
    "shortDescTe" text NOT NULL,
    "areaLabel" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "tags" json NOT NULL,
    "thenImageUrl" text,
    "thenYearLabel" text,
    "thenSourceName" text,
    "thenSourceUrl" text,
    "nowImageUrl" text,
    "isDemoImage" boolean NOT NULL DEFAULT true,
    "isSeeded" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "place__slug__unique_idx" ON "place" USING btree ("slug");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "guest_profile"
    ADD CONSTRAINT "guest_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "memory"
    ADD CONSTRAINT "memory_fk_0"
    FOREIGN KEY("placeId")
    REFERENCES "place"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "memory"
    ADD CONSTRAINT "memory_fk_1"
    FOREIGN KEY("authorProfileId")
    REFERENCES "guest_profile"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "memory_translation"
    ADD CONSTRAINT "memory_translation_fk_0"
    FOREIGN KEY("memoryId")
    REFERENCES "memory"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR yaadein
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('yaadein', '20261219122918186-yaadein_places_map', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122918186-yaadein_places_map', "timestamp" = now();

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
