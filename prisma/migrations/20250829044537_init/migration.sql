-- CreateTable
CREATE TABLE "public"."TagManage" (
    "id" SERIAL NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "publish" BOOLEAN NOT NULL DEFAULT true,
    "uuid" TEXT,
    "rangeId" INTEGER NOT NULL,

    CONSTRAINT "TagManage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."RangeManage" (
    "id" SERIAL NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "publish" BOOLEAN NOT NULL DEFAULT true,
    "uuid" TEXT,

    CONSTRAINT "RangeManage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Asset" (
    "id" SERIAL NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "author" TEXT,
    "md" TEXT,
    "publish" BOOLEAN NOT NULL DEFAULT true,
    "uuid" TEXT,

    CONSTRAINT "Asset_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Reference" (
    "id" SERIAL NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "referenceLink" TEXT NOT NULL,
    "description" TEXT,
    "publish" BOOLEAN NOT NULL DEFAULT true,
    "uuid" TEXT,

    CONSTRAINT "Reference_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Image" (
    "id" SERIAL NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "imageLink" TEXT NOT NULL,
    "name" TEXT,
    "md" TEXT,
    "publish" BOOLEAN NOT NULL DEFAULT true,
    "uuid" TEXT,

    CONSTRAINT "Image_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."_AssetToTagManage" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,

    CONSTRAINT "_AssetToTagManage_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "public"."_AssetToImage" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,

    CONSTRAINT "_AssetToImage_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "public"."_AssetToReference" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,

    CONSTRAINT "_AssetToReference_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "public"."_ImageToReference" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,

    CONSTRAINT "_ImageToReference_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "_AssetToTagManage_B_index" ON "public"."_AssetToTagManage"("B");

-- CreateIndex
CREATE INDEX "_AssetToImage_B_index" ON "public"."_AssetToImage"("B");

-- CreateIndex
CREATE INDEX "_AssetToReference_B_index" ON "public"."_AssetToReference"("B");

-- CreateIndex
CREATE INDEX "_ImageToReference_B_index" ON "public"."_ImageToReference"("B");

-- AddForeignKey
ALTER TABLE "public"."TagManage" ADD CONSTRAINT "TagManage_rangeId_fkey" FOREIGN KEY ("rangeId") REFERENCES "public"."RangeManage"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_AssetToTagManage" ADD CONSTRAINT "_AssetToTagManage_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."Asset"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_AssetToTagManage" ADD CONSTRAINT "_AssetToTagManage_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."TagManage"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_AssetToImage" ADD CONSTRAINT "_AssetToImage_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."Asset"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_AssetToImage" ADD CONSTRAINT "_AssetToImage_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."Image"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_AssetToReference" ADD CONSTRAINT "_AssetToReference_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."Asset"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_AssetToReference" ADD CONSTRAINT "_AssetToReference_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."Reference"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_ImageToReference" ADD CONSTRAINT "_ImageToReference_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."Image"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_ImageToReference" ADD CONSTRAINT "_ImageToReference_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."Reference"("id") ON DELETE CASCADE ON UPDATE CASCADE;
