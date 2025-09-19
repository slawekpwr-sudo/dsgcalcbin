.class public Lorg/apache/tools/bzip2/CBZip2OutputStream;
.super Ljava/io/OutputStream;
.source "CBZip2OutputStream.java"

# interfaces
.implements Lorg/apache/tools/bzip2/BZip2Constants;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;
    }
.end annotation


# static fields
.field protected static final CLEARMASK:I = -0x200001

.field protected static final DEPTH_THRESH:I = 0xa

.field protected static final GREATER_ICOST:I = 0xf

.field protected static final LESSER_ICOST:I = 0x0

.field protected static final QSORT_STACK_SIZE:I = 0x3e8

.field protected static final SETMASK:I = 0x200000

.field protected static final SMALL_THRESH:I = 0x14


# instance fields
.field private allowableBlockSize:I

.field private block:[C

.field private blockCRC:I

.field blockRandomised:Z

.field blockSize100k:I

.field bsBuff:I

.field bsLive:I

.field private bsStream:Ljava/io/OutputStream;

.field bytesOut:I

.field closed:Z

.field private combinedCRC:I

.field private currentChar:I

.field private firstAttempt:Z

.field private ftab:[I

.field private inUse:[Z

.field private incs:[I

.field last:I

.field mCrc:Lorg/apache/tools/bzip2/CRC;

.field private mtfFreq:[I

.field private nBlocksRandomised:I

.field private nInUse:I

.field private nMTF:I

.field origPtr:I

.field private quadrant:[I

.field private runLength:I

.field private selector:[C

.field private selectorMtf:[C

.field private seqToUnseq:[C

.field private szptr:[S

.field private unseqToSeq:[C

.field private workDone:I

.field private workFactor:I

.field private workLimit:I

.field private zptr:[I


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x9

    .line 276
    invoke-direct {p0, p1, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;-><init>(Ljava/io/OutputStream;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 240
    new-instance v0, Lorg/apache/tools/bzip2/CRC;

    invoke-direct {v0}, Lorg/apache/tools/bzip2/CRC;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mCrc:Lorg/apache/tools/bzip2/CRC;

    const/16 v0, 0x100

    new-array v1, v0, [Z

    .line 242
    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    new-array v1, v0, [C

    .line 245
    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->seqToUnseq:[C

    new-array v0, v0, [C

    .line 246
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->unseqToSeq:[C

    const/16 v0, 0x4652

    new-array v1, v0, [C

    .line 248
    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selector:[C

    new-array v0, v0, [C

    .line 249
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selectorMtf:[C

    const/16 v0, 0x102

    new-array v0, v0, [I

    .line 259
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    const/4 v0, -0x1

    .line 272
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 v0, 0x0

    .line 273
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    .line 373
    iput-boolean v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->closed:Z

    const/16 v0, 0xe

    new-array v0, v0, [I

    .line 1500
    fill-array-data v0, :array_0

    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->incs:[I

    const/4 v0, 0x0

    .line 281
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    .line 282
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->quadrant:[I

    .line 283
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    .line 284
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    .line 286
    invoke-direct {p0, p1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsSetStream(Ljava/io/OutputStream;)V

    const/16 p1, 0x32

    .line 288
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workFactor:I

    const/16 p1, 0x9

    if-le p2, p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    const/4 p2, 0x1

    if-ge p1, p2, :cond_1

    const/4 p1, 0x1

    .line 295
    :cond_1
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockSize100k:I

    .line 296
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->allocateCompressStructures()V

    .line 297
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->initialize()V

    .line 298
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->initBlock()V

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x4
        0xd
        0x28
        0x79
        0x16c
        0x445
        0xcd0
        0x2671
        0x7354
        0x159fd
        0x40df8
        0xc29e9
        0x247dbc
    .end array-data
.end method

.method private allocateCompressStructures()V
    .locals 2

    .line 1505
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockSize100k:I

    const v1, 0x186a0

    mul-int v0, v0, v1

    add-int/lit8 v1, v0, 0x1

    add-int/lit8 v1, v1, 0x14

    .line 1506
    new-array v1, v1, [C

    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v1, v0, 0x14

    .line 1507
    new-array v1, v1, [I

    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->quadrant:[I

    .line 1508
    new-array v1, v0, [I

    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    const v1, 0x10001

    new-array v1, v1, [I

    .line 1509
    iput-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    .line 1511
    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->quadrant:[I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    :cond_0
    mul-int/lit8 v0, v0, 0x2

    .line 1530
    new-array v0, v0, [S

    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    return-void
.end method

.method private bsFinishedWithStream()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 519
    :goto_0
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    if-lez v0, :cond_0

    .line 520
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    shr-int/lit8 v0, v0, 0x18

    .line 522
    :try_start_0
    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsStream:Ljava/io/OutputStream;

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 526
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 527
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    add-int/lit8 v0, v0, -0x8

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    .line 528
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    goto :goto_0

    :catch_0
    move-exception v0

    .line 524
    throw v0

    :cond_0
    return-void
.end method

.method private bsPutIntVS(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 560
    invoke-direct {p0, p1, p2}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    return-void
.end method

.method private bsPutUChar(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 549
    invoke-direct {p0, v0, p1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    return-void
.end method

.method private bsPutint(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x8

    .line 553
    invoke-direct {p0, v1, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    .line 554
    invoke-direct {p0, v1, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 555
    invoke-direct {p0, v1, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    and-int/lit16 p1, p1, 0xff

    .line 556
    invoke-direct {p0, v1, p1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    return-void
.end method

.method private bsSetStream(Ljava/io/OutputStream;)V
    .locals 0

    .line 512
    iput-object p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsStream:Ljava/io/OutputStream;

    const/4 p1, 0x0

    .line 513
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    .line 514
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 515
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    return-void
.end method

.method private bsW(II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 533
    :goto_0
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    .line 534
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    shr-int/lit8 v0, v0, 0x18

    .line 536
    :try_start_0
    iget-object v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsStream:Ljava/io/OutputStream;

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 540
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    shl-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    .line 541
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    .line 542
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    goto :goto_0

    :catch_0
    move-exception p1

    .line 538
    throw p1

    .line 544
    :cond_0
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    rsub-int/lit8 v2, v0, 0x20

    sub-int/2addr v2, p1

    shl-int/2addr p2, v2

    or-int/2addr p2, v1

    iput p2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsBuff:I

    add-int/2addr v0, p1

    .line 545
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsLive:I

    return-void
.end method

.method private doReversibleTransformation()V
    .locals 4

    .line 1342
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workFactor:I

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    mul-int v0, v0, v1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    const/4 v0, 0x0

    .line 1343
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    .line 1344
    iput-boolean v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockRandomised:Z

    const/4 v1, 0x1

    .line 1345
    iput-boolean v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    .line 1347
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mainSort()V

    .line 1349
    iget v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    if-le v2, v3, :cond_0

    iget-boolean v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    if-eqz v2, :cond_0

    .line 1350
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->randomiseBlock()V

    .line 1351
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    .line 1352
    iput-boolean v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockRandomised:Z

    .line 1353
    iput-boolean v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    .line 1354
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mainSort()V

    :cond_0
    const/4 v1, -0x1

    .line 1357
    iput v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->origPtr:I

    .line 1358
    :goto_0
    iget v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-gt v0, v2, :cond_2

    .line 1359
    iget-object v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v2, v2, v0

    if-nez v2, :cond_1

    .line 1360
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->origPtr:I

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1365
    :cond_2
    :goto_1
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->origPtr:I

    if-ne v0, v1, :cond_3

    .line 1366
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_3
    return-void
.end method

.method private endBlock()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 433
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mCrc:Lorg/apache/tools/bzip2/CRC;

    invoke-virtual {v0}, Lorg/apache/tools/bzip2/CRC;->getFinalCRC()I

    move-result v0

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockCRC:I

    .line 434
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->combinedCRC:I

    shl-int/lit8 v1, v0, 0x1

    ushr-int/lit8 v0, v0, 0x1f

    or-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->combinedCRC:I

    .line 435
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->combinedCRC:I

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockCRC:I

    xor-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->combinedCRC:I

    .line 438
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->doReversibleTransformation()V

    const/16 v0, 0x31

    .line 453
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x41

    .line 454
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x59

    .line 455
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v1, 0x26

    .line 456
    invoke-direct {p0, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v1, 0x53

    .line 457
    invoke-direct {p0, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    .line 458
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    .line 461
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockCRC:I

    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutint(I)V

    .line 464
    iget-boolean v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockRandomised:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 465
    invoke-direct {p0, v1, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    .line 466
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nBlocksRandomised:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nBlocksRandomised:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 468
    invoke-direct {p0, v1, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    .line 472
    :goto_0
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->moveToFrontCodeAndSend()V

    return-void
.end method

.method private endCompression()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x17

    .line 483
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x72

    .line 484
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x45

    .line 485
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x38

    .line 486
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x50

    .line 487
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    const/16 v0, 0x90

    .line 488
    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    .line 490
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->combinedCRC:I

    invoke-direct {p0, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutint(I)V

    .line 492
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsFinishedWithStream()V

    return-void
.end method

.method private fullGtU(II)Z
    .locals 9

    .line 1375
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    const/4 v1, 0x1

    add-int/2addr p1, v1

    aget-char v2, v0, p1

    add-int/2addr p2, v1

    .line 1376
    aget-char v3, v0, p2

    const/4 v4, 0x0

    if-eq v2, v3, :cond_1

    if-le v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    add-int/2addr p1, v1

    .line 1383
    aget-char v2, v0, p1

    add-int/2addr p2, v1

    .line 1384
    aget-char v3, v0, p2

    if-eq v2, v3, :cond_3

    if-le v2, v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1

    :cond_3
    add-int/2addr p1, v1

    .line 1391
    aget-char v2, v0, p1

    add-int/2addr p2, v1

    .line 1392
    aget-char v3, v0, p2

    if-eq v2, v3, :cond_5

    if-le v2, v3, :cond_4

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    return v1

    :cond_5
    add-int/2addr p1, v1

    .line 1399
    aget-char v2, v0, p1

    add-int/2addr p2, v1

    .line 1400
    aget-char v3, v0, p2

    if-eq v2, v3, :cond_7

    if-le v2, v3, :cond_6

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    return v1

    :cond_7
    add-int/2addr p1, v1

    .line 1407
    aget-char v2, v0, p1

    add-int/2addr p2, v1

    .line 1408
    aget-char v3, v0, p2

    if-eq v2, v3, :cond_9

    if-le v2, v3, :cond_8

    goto :goto_4

    :cond_8
    const/4 v1, 0x0

    :goto_4
    return v1

    :cond_9
    add-int/2addr p1, v1

    .line 1415
    aget-char v2, v0, p1

    add-int/2addr p2, v1

    .line 1416
    aget-char v0, v0, p2

    if-eq v2, v0, :cond_b

    if-le v2, v0, :cond_a

    goto :goto_5

    :cond_a
    const/4 v1, 0x0

    :goto_5
    return v1

    .line 1423
    :cond_b
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v0, v1

    .line 1426
    :cond_c
    iget-object v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v3, p1, 0x1

    aget-char v5, v2, v3

    add-int/lit8 v6, p2, 0x1

    .line 1427
    aget-char v7, v2, v6

    if-eq v5, v7, :cond_e

    if-le v5, v7, :cond_d

    goto :goto_6

    :cond_d
    const/4 v1, 0x0

    :goto_6
    return v1

    .line 1431
    :cond_e
    iget-object v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->quadrant:[I

    aget p1, v5, p1

    .line 1432
    aget p2, v5, p2

    if-eq p1, p2, :cond_10

    if-le p1, p2, :cond_f

    goto :goto_7

    :cond_f
    const/4 v1, 0x0

    :goto_7
    return v1

    :cond_10
    add-int/lit8 p1, v3, 0x1

    .line 1439
    aget-char p2, v2, p1

    add-int/lit8 v7, v6, 0x1

    .line 1440
    aget-char v8, v2, v7

    if-eq p2, v8, :cond_12

    if-le p2, v8, :cond_11

    goto :goto_8

    :cond_11
    const/4 v1, 0x0

    :goto_8
    return v1

    .line 1444
    :cond_12
    aget p2, v5, v3

    .line 1445
    aget v3, v5, v6

    if-eq p2, v3, :cond_14

    if-le p2, v3, :cond_13

    goto :goto_9

    :cond_13
    const/4 v1, 0x0

    :goto_9
    return v1

    :cond_14
    add-int/lit8 p2, p1, 0x1

    .line 1452
    aget-char v3, v2, p2

    add-int/lit8 v6, v7, 0x1

    .line 1453
    aget-char v8, v2, v6

    if-eq v3, v8, :cond_16

    if-le v3, v8, :cond_15

    goto :goto_a

    :cond_15
    const/4 v1, 0x0

    :goto_a
    return v1

    .line 1457
    :cond_16
    aget p1, v5, p1

    .line 1458
    aget v3, v5, v7

    if-eq p1, v3, :cond_18

    if-le p1, v3, :cond_17

    goto :goto_b

    :cond_17
    const/4 v1, 0x0

    :goto_b
    return v1

    :cond_18
    add-int/lit8 p1, p2, 0x1

    .line 1465
    aget-char v3, v2, p1

    add-int/lit8 v7, v6, 0x1

    .line 1466
    aget-char v2, v2, v7

    if-eq v3, v2, :cond_1a

    if-le v3, v2, :cond_19

    goto :goto_c

    :cond_19
    const/4 v1, 0x0

    :goto_c
    return v1

    .line 1470
    :cond_1a
    aget p2, v5, p2

    .line 1471
    aget v2, v5, v6

    if-eq p2, v2, :cond_1c

    if-le p2, v2, :cond_1b

    goto :goto_d

    :cond_1b
    const/4 v1, 0x0

    :goto_d
    return v1

    .line 1478
    :cond_1c
    iget p2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-le p1, p2, :cond_1d

    sub-int/2addr p1, p2

    add-int/lit8 p1, p1, -0x1

    .line 1482
    :cond_1d
    iget p2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-le v7, p2, :cond_1e

    sub-int/2addr v7, p2

    add-int/lit8 v7, v7, -0x1

    :cond_1e
    move p2, v7

    add-int/lit8 v0, v0, -0x4

    .line 1488
    iget v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    add-int/2addr v2, v1

    iput v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    if-gez v0, :cond_c

    return v4
.end method

.method private generateMTFValues()V
    .locals 12

    const/16 v0, 0x100

    new-array v0, v0, [C

    .line 1542
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->makeMaps()V

    .line 1543
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nInUse:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-gt v4, v1, :cond_0

    .line 1546
    iget-object v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aput v3, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 1551
    :goto_1
    iget v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nInUse:I

    if-ge v4, v5, :cond_1

    int-to-char v5, v4

    .line 1552
    aput-char v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 1556
    :goto_2
    iget v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    const/4 v8, 0x2

    if-gt v4, v7, :cond_8

    .line 1559
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->unseqToSeq:[C

    iget-object v9, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget-object v10, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v10, v10, v4

    aget-char v9, v9, v10

    aget-char v7, v7, v9

    .line 1562
    aget-char v9, v0, v3

    const/4 v10, 0x0

    :goto_3
    if-eq v7, v9, :cond_2

    add-int/lit8 v10, v10, 0x1

    .line 1566
    aget-char v11, v0, v10

    .line 1567
    aput-char v9, v0, v10

    move v9, v11

    goto :goto_3

    :cond_2
    aput-char v9, v0, v3

    if-nez v10, :cond_3

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_3
    if-lez v5, :cond_7

    add-int/lit8 v5, v5, -0x1

    .line 1577
    :goto_4
    rem-int/lit8 v7, v5, 0x2

    if-eqz v7, :cond_5

    if-eq v7, v2, :cond_4

    goto :goto_5

    .line 1584
    :cond_4
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aput-short v2, v7, v6

    add-int/lit8 v6, v6, 0x1

    .line 1586
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v9, v7, v2

    add-int/2addr v9, v2

    aput v9, v7, v2

    goto :goto_5

    .line 1579
    :cond_5
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aput-short v3, v7, v6

    add-int/lit8 v6, v6, 0x1

    .line 1581
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v9, v7, v3

    add-int/2addr v9, v2

    aput v9, v7, v3

    :goto_5
    if-ge v5, v8, :cond_6

    const/4 v5, 0x0

    goto :goto_6

    :cond_6
    add-int/lit8 v5, v5, -0x2

    .line 1592
    div-int/2addr v5, v8

    goto :goto_4

    .line 1596
    :cond_7
    :goto_6
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    add-int/lit8 v10, v10, 0x1

    int-to-short v8, v10

    aput-short v8, v7, v6

    add-int/2addr v6, v2

    .line 1598
    iget-object v7, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v8, v7, v10

    add-int/2addr v8, v2

    aput v8, v7, v10

    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_8
    if-lez v5, :cond_c

    add-int/lit8 v5, v5, -0x1

    .line 1605
    :goto_8
    rem-int/lit8 v0, v5, 0x2

    if-eqz v0, :cond_a

    if-eq v0, v2, :cond_9

    goto :goto_9

    .line 1612
    :cond_9
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aput-short v2, v0, v6

    add-int/lit8 v6, v6, 0x1

    .line 1614
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v4, v0, v2

    add-int/2addr v4, v2

    aput v4, v0, v2

    goto :goto_9

    .line 1607
    :cond_a
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aput-short v3, v0, v6

    add-int/lit8 v6, v6, 0x1

    .line 1609
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v4, v0, v3

    add-int/2addr v4, v2

    aput v4, v0, v3

    :goto_9
    if-ge v5, v8, :cond_b

    goto :goto_a

    :cond_b
    add-int/lit8 v5, v5, -0x2

    .line 1620
    div-int/2addr v5, v8

    goto :goto_8

    .line 1624
    :cond_c
    :goto_a
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    int-to-short v3, v1

    aput-short v3, v0, v6

    add-int/2addr v6, v2

    .line 1626
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v3, v0, v1

    add-int/2addr v3, v2

    aput v3, v0, v1

    .line 1628
    iput v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nMTF:I

    return-void
.end method

.method private hbAssignCodes([I[CIII)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-gt p3, p4, :cond_2

    move v2, v1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, p5, :cond_1

    .line 502
    aget-char v3, p2, v1

    if-ne v3, p3, :cond_0

    .line 503
    aput v2, p1, v1

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    shl-int/lit8 v1, v2, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected static hbMakeCodeLengths([C[III)V
    .locals 17

    move/from16 v0, p2

    const/16 v1, 0x104

    new-array v2, v1, [I

    const/16 v3, 0x204

    new-array v4, v3, [I

    new-array v5, v3, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x1

    if-ge v7, v0, :cond_1

    add-int/lit8 v9, v7, 0x1

    .line 85
    aget v10, p1, v7

    if-nez v10, :cond_0

    goto :goto_1

    :cond_0
    aget v8, p1, v7

    :goto_1
    shl-int/lit8 v7, v8, 0x8

    aput v7, v4, v9

    move v7, v9

    goto :goto_0

    :cond_1
    :goto_2
    aput v6, v2, v6

    aput v6, v4, v6

    const/4 v7, -0x2

    aput v7, v5, v6

    const/4 v7, 0x1

    const/4 v9, 0x0

    :goto_3
    const/4 v10, -0x1

    if-gt v7, v0, :cond_3

    .line 97
    aput v10, v5, v7

    add-int/lit8 v9, v9, 0x1

    .line 99
    aput v7, v2, v9

    .line 103
    aget v10, v2, v9

    move v11, v9

    .line 104
    :goto_4
    aget v12, v4, v10

    shr-int/lit8 v13, v11, 0x1

    aget v14, v2, v13

    aget v14, v4, v14

    if-ge v12, v14, :cond_2

    .line 105
    aget v12, v2, v13

    aput v12, v2, v11

    move v11, v13

    goto :goto_4

    .line 108
    :cond_2
    aput v10, v2, v11

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_3
    if-lt v9, v1, :cond_4

    .line 112
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_4
    move v7, v0

    :goto_5
    if-le v9, v8, :cond_d

    .line 116
    aget v11, v2, v8

    .line 117
    aget v12, v2, v9

    aput v12, v2, v8

    add-int/lit8 v9, v9, -0x1

    .line 122
    aget v12, v2, v8

    const/4 v13, 0x1

    :goto_6
    shl-int/lit8 v14, v13, 0x1

    if-le v14, v9, :cond_5

    goto :goto_7

    :cond_5
    if-ge v14, v9, :cond_6

    add-int/lit8 v15, v14, 0x1

    .line 128
    aget v16, v2, v15

    aget v1, v4, v16

    aget v16, v2, v14

    aget v6, v4, v16

    if-ge v1, v6, :cond_6

    move v14, v15

    .line 132
    :cond_6
    aget v1, v4, v12

    aget v6, v2, v14

    aget v6, v4, v6

    if-ge v1, v6, :cond_c

    .line 138
    :goto_7
    aput v12, v2, v13

    .line 140
    aget v1, v2, v8

    .line 141
    aget v6, v2, v9

    aput v6, v2, v8

    add-int/lit8 v6, v9, -0x1

    .line 146
    aget v15, v2, v8

    const/4 v9, 0x1

    :goto_8
    shl-int/lit8 v12, v9, 0x1

    if-le v12, v6, :cond_7

    goto :goto_9

    :cond_7
    if-ge v12, v6, :cond_8

    add-int/lit8 v13, v12, 0x1

    .line 152
    aget v14, v2, v13

    aget v14, v4, v14

    aget v16, v2, v12

    aget v3, v4, v16

    if-ge v14, v3, :cond_8

    move v12, v13

    .line 156
    :cond_8
    aget v3, v4, v15

    aget v13, v2, v12

    aget v13, v4, v13

    if-ge v3, v13, :cond_b

    .line 162
    :goto_9
    aput v15, v2, v9

    add-int/lit8 v7, v7, 0x1

    .line 165
    aput v7, v5, v1

    aput v7, v5, v11

    .line 167
    aget v3, v4, v11

    and-int/lit16 v3, v3, -0x100

    aget v9, v4, v1

    and-int/lit16 v9, v9, -0x100

    add-int/2addr v3, v9

    aget v9, v4, v11

    and-int/lit16 v9, v9, 0xff

    aget v12, v4, v1

    and-int/lit16 v12, v12, 0xff

    if-le v9, v12, :cond_9

    aget v1, v4, v11

    goto :goto_a

    :cond_9
    aget v1, v4, v1

    :goto_a
    and-int/lit16 v1, v1, 0xff

    add-int/2addr v1, v8

    or-int/2addr v1, v3

    aput v1, v4, v7

    .line 174
    aput v10, v5, v7

    add-int/lit8 v9, v6, 0x1

    .line 176
    aput v7, v2, v9

    .line 180
    aget v1, v2, v9

    move v3, v9

    .line 181
    :goto_b
    aget v6, v4, v1

    shr-int/lit8 v11, v3, 0x1

    aget v12, v2, v11

    aget v12, v4, v12

    if-ge v6, v12, :cond_a

    .line 182
    aget v6, v2, v11

    aput v6, v2, v3

    move v3, v11

    goto :goto_b

    .line 185
    :cond_a
    aput v1, v2, v3

    const/16 v1, 0x104

    const/16 v3, 0x204

    const/4 v6, 0x0

    goto/16 :goto_5

    .line 159
    :cond_b
    aget v3, v2, v12

    aput v3, v2, v9

    move v9, v12

    const/16 v3, 0x204

    goto :goto_8

    .line 135
    :cond_c
    aget v1, v2, v14

    aput v1, v2, v13

    move v13, v14

    const/16 v1, 0x104

    const/16 v3, 0x204

    const/4 v6, 0x0

    goto/16 :goto_6

    :cond_d
    const/16 v1, 0x204

    if-lt v7, v1, :cond_e

    .line 189
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_e
    const/4 v3, 0x1

    const/4 v6, 0x0

    :goto_c
    if-gt v3, v0, :cond_11

    move v7, v3

    const/4 v9, 0x0

    .line 196
    :goto_d
    aget v10, v5, v7

    if-ltz v10, :cond_f

    .line 197
    aget v7, v5, v7

    add-int/lit8 v9, v9, 0x1

    goto :goto_d

    :cond_f
    add-int/lit8 v7, v3, -0x1

    int-to-char v10, v9

    .line 200
    aput-char v10, p0, v7

    move/from16 v7, p3

    if-le v9, v7, :cond_10

    const/4 v6, 0x1

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_11
    move/from16 v7, p3

    if-nez v6, :cond_12

    return-void

    :cond_12
    const/4 v3, 0x1

    :goto_e
    if-ge v3, v0, :cond_13

    .line 211
    aget v6, v4, v3

    shr-int/lit8 v6, v6, 0x8

    .line 212
    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v8

    shl-int/lit8 v6, v6, 0x8

    .line 213
    aput v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_13
    const/16 v1, 0x104

    const/16 v3, 0x204

    const/4 v6, 0x0

    goto/16 :goto_2
.end method

.method private initBlock()V
    .locals 3

    .line 420
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mCrc:Lorg/apache/tools/bzip2/CRC;

    invoke-virtual {v0}, Lorg/apache/tools/bzip2/CRC;->initialiseCRC()V

    const/4 v0, -0x1

    .line 421
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x100

    if-ge v1, v2, :cond_0

    .line 425
    iget-object v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const v0, 0x186a0

    .line 429
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockSize100k:I

    mul-int v1, v1, v0

    add-int/lit8 v1, v1, -0x14

    iput v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->allowableBlockSize:I

    return-void
.end method

.method private initialize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 404
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    .line 405
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nBlocksRandomised:I

    const/16 v1, 0x68

    .line 410
    invoke-direct {p0, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    .line 411
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->blockSize100k:I

    add-int/lit8 v1, v1, 0x30

    invoke-direct {p0, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutUChar(I)V

    .line 413
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->combinedCRC:I

    return-void
.end method

.method private mainSort()V
    .locals 19

    move-object/from16 v0, p0

    const/16 v1, 0x100

    new-array v2, v1, [I

    new-array v3, v1, [I

    new-array v4, v1, [Z

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/4 v7, 0x2

    const/16 v8, 0x14

    const/4 v9, 0x1

    if-ge v6, v8, :cond_0

    .line 1135
    iget-object v8, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget v10, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int v11, v10, v6

    add-int/2addr v11, v7

    add-int/2addr v10, v9

    rem-int v7, v6, v10

    add-int/2addr v7, v9

    aget-char v7, v8, v7

    aput-char v7, v8, v11

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 1137
    :goto_1
    iget v10, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v11, v10, 0x14

    if-gt v6, v11, :cond_1

    .line 1138
    iget-object v10, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->quadrant:[I

    aput v5, v10, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 1141
    :cond_1
    iget-object v6, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v11, v10, 0x1

    aget-char v11, v6, v11

    aput-char v11, v6, v5

    const/16 v6, 0xfa0

    if-ge v10, v6, :cond_3

    const/4 v1, 0x0

    .line 1148
    :goto_2
    iget v2, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-gt v1, v2, :cond_2

    .line 1149
    iget-object v2, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aput v1, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1151
    :cond_2
    iput-boolean v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    .line 1152
    iput v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    iput v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    .line 1153
    invoke-direct {v0, v5, v2, v5}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->simpleSort(III)V

    goto/16 :goto_14

    :cond_3
    const/4 v6, 0x0

    :goto_3
    const/16 v10, 0xff

    if-gt v6, v10, :cond_4

    .line 1157
    aput-boolean v5, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_4
    const/4 v6, 0x0

    :goto_4
    const/high16 v11, 0x10000

    if-gt v6, v11, :cond_5

    .line 1161
    iget-object v11, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    aput v5, v11, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 1164
    :cond_5
    iget-object v6, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    aget-char v6, v6, v5

    move v12, v6

    const/4 v6, 0x0

    .line 1165
    :goto_5
    iget v13, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-gt v6, v13, :cond_6

    .line 1166
    iget-object v13, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v6, v6, 0x1

    aget-char v13, v13, v6

    .line 1167
    iget-object v14, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    shl-int/lit8 v12, v12, 0x8

    add-int/2addr v12, v13

    aget v15, v14, v12

    add-int/2addr v15, v9

    aput v15, v14, v12

    move v12, v13

    goto :goto_5

    :cond_6
    const/4 v6, 0x1

    :goto_6
    if-gt v6, v11, :cond_7

    .line 1172
    iget-object v12, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    aget v13, v12, v6

    add-int/lit8 v14, v6, -0x1

    aget v14, v12, v14

    add-int/2addr v13, v14

    aput v13, v12, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 1175
    :cond_7
    iget-object v6, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    aget-char v6, v6, v9

    move v11, v6

    const/4 v6, 0x0

    .line 1176
    :goto_7
    iget v12, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-ge v6, v12, :cond_8

    .line 1177
    iget-object v12, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v13, v6, 0x2

    aget-char v12, v12, v13

    shl-int/lit8 v11, v11, 0x8

    add-int/2addr v11, v12

    .line 1180
    iget-object v13, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    aget v14, v13, v11

    sub-int/2addr v14, v9

    aput v14, v13, v11

    .line 1181
    iget-object v14, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v11, v13, v11

    aput v6, v14, v11

    add-int/lit8 v6, v6, 0x1

    move v11, v12

    goto :goto_7

    .line 1184
    :cond_8
    iget-object v6, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v11, v12, 0x1

    aget-char v11, v6, v11

    shl-int/lit8 v11, v11, 0x8

    aget-char v6, v6, v9

    add-int/2addr v11, v6

    .line 1185
    iget-object v6, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    aget v13, v6, v11

    sub-int/2addr v13, v9

    aput v13, v6, v11

    .line 1186
    iget-object v13, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v6, v6, v11

    aput v12, v13, v6

    const/4 v6, 0x0

    :goto_8
    if-gt v6, v10, :cond_9

    .line 1195
    aput v6, v2, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_9
    const/4 v6, 0x1

    :cond_a
    mul-int/lit8 v6, v6, 0x3

    add-int/2addr v6, v9

    if-le v6, v1, :cond_a

    .line 1206
    :cond_b
    div-int/lit8 v6, v6, 0x3

    move v1, v6

    :goto_9
    if-gt v1, v10, :cond_e

    .line 1208
    aget v11, v2, v1

    move v12, v1

    .line 1212
    :goto_a
    iget-object v13, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    sub-int v14, v12, v6

    aget v15, v2, v14

    add-int/2addr v15, v9

    shl-int/lit8 v15, v15, 0x8

    aget v15, v13, v15

    aget v16, v2, v14

    shl-int/lit8 v16, v16, 0x8

    aget v16, v13, v16

    sub-int v15, v15, v16

    add-int/lit8 v16, v11, 0x1

    shl-int/lit8 v16, v16, 0x8

    aget v16, v13, v16

    shl-int/lit8 v17, v11, 0x8

    aget v13, v13, v17

    sub-int v13, v16, v13

    if-le v15, v13, :cond_d

    .line 1213
    aget v13, v2, v14

    aput v13, v2, v12

    add-int/lit8 v12, v6, -0x1

    if-gt v14, v12, :cond_c

    move v12, v14

    goto :goto_b

    :cond_c
    move v12, v14

    goto :goto_a

    .line 1219
    :cond_d
    :goto_b
    aput v11, v2, v12

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_e
    if-ne v6, v9, :cond_b

    const/4 v1, 0x0

    :goto_c
    if-gt v1, v10, :cond_1b

    .line 1232
    aget v6, v2, v1

    const/4 v11, 0x0

    :goto_d
    const/high16 v12, 0x200000

    const v13, -0x200001

    if-gt v11, v10, :cond_11

    shl-int/lit8 v14, v6, 0x8

    add-int/2addr v14, v11

    .line 1243
    iget-object v15, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    aget v16, v15, v14

    and-int v5, v16, v12

    if-eq v5, v12, :cond_10

    .line 1244
    aget v5, v15, v14

    and-int/2addr v5, v13

    add-int/lit8 v16, v14, 0x1

    .line 1245
    aget v15, v15, v16

    and-int/2addr v13, v15

    sub-int/2addr v13, v9

    if-le v13, v5, :cond_f

    .line 1247
    invoke-direct {v0, v5, v13, v7}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->qSort3(III)V

    .line 1249
    iget v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    iget v13, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    if-le v5, v13, :cond_f

    iget-boolean v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    if-eqz v5, :cond_f

    return-void

    .line 1253
    :cond_f
    iget-object v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    aget v13, v5, v14

    or-int/2addr v12, v13

    aput v12, v5, v14

    :cond_10
    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x0

    goto :goto_d

    .line 1265
    :cond_11
    aput-boolean v9, v4, v6

    if-ge v1, v10, :cond_15

    .line 1268
    iget-object v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    shl-int/lit8 v11, v6, 0x8

    aget v11, v5, v11

    and-int/2addr v11, v13

    add-int/lit8 v14, v6, 0x1

    shl-int/lit8 v14, v14, 0x8

    .line 1269
    aget v5, v5, v14

    and-int/2addr v5, v13

    sub-int/2addr v5, v11

    const/4 v14, 0x0

    :goto_e
    shr-int v15, v5, v14

    const v7, 0xfffe

    if-le v15, v7, :cond_12

    add-int/lit8 v14, v14, 0x1

    const/4 v7, 0x2

    goto :goto_e

    :cond_12
    const/4 v7, 0x0

    :goto_f
    if-ge v7, v5, :cond_14

    .line 1277
    iget-object v15, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    add-int v18, v11, v7

    aget v15, v15, v18

    shr-int v18, v7, v14

    .line 1279
    iget-object v12, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->quadrant:[I

    aput v18, v12, v15

    if-ge v15, v8, :cond_13

    .line 1281
    iget v8, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v15, v8

    add-int/2addr v15, v9

    aput v18, v12, v15

    :cond_13
    add-int/lit8 v7, v7, 0x1

    const/16 v8, 0x14

    const/high16 v12, 0x200000

    goto :goto_f

    :cond_14
    add-int/lit8 v5, v5, -0x1

    shr-int/2addr v5, v14

    const v7, 0xffff

    if-le v5, v7, :cond_15

    .line 1286
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_15
    const/4 v5, 0x0

    :goto_10
    if-gt v5, v10, :cond_16

    .line 1295
    iget-object v7, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    shl-int/lit8 v8, v5, 0x8

    add-int/2addr v8, v6

    aget v7, v7, v8

    and-int/2addr v7, v13

    aput v7, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 1298
    :cond_16
    iget-object v5, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    shl-int/lit8 v7, v6, 0x8

    aget v5, v5, v7

    and-int/2addr v5, v13

    .line 1299
    :goto_11
    iget-object v7, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    add-int/lit8 v8, v6, 0x1

    shl-int/lit8 v8, v8, 0x8

    aget v7, v7, v8

    and-int/2addr v7, v13

    if-ge v5, v7, :cond_19

    .line 1300
    iget-object v7, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget-object v8, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v11, v8, v5

    aget-char v7, v7, v11

    .line 1301
    aget-boolean v11, v4, v7

    if-nez v11, :cond_18

    .line 1302
    aget v11, v3, v7

    aget v12, v8, v5

    if-nez v12, :cond_17

    iget v12, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    goto :goto_12

    :cond_17
    aget v12, v8, v5

    sub-int/2addr v12, v9

    :goto_12
    aput v12, v8, v11

    .line 1303
    aget v8, v3, v7

    add-int/2addr v8, v9

    aput v8, v3, v7

    :cond_18
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    :cond_19
    const/4 v5, 0x0

    :goto_13
    if-gt v5, v10, :cond_1a

    .line 1308
    iget-object v7, v0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->ftab:[I

    shl-int/lit8 v8, v5, 0x8

    add-int/2addr v8, v6

    aget v11, v7, v8

    const/high16 v12, 0x200000

    or-int/2addr v11, v12

    aput v11, v7, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x2

    const/16 v8, 0x14

    goto/16 :goto_c

    :cond_1b
    :goto_14
    return-void
.end method

.method private makeMaps()V
    .locals 4

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nInUse:I

    :goto_0
    const/16 v1, 0x100

    if-ge v0, v1, :cond_1

    .line 63
    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_0

    .line 64
    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->seqToUnseq:[C

    iget v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nInUse:I

    int-to-char v3, v0

    aput-char v3, v1, v2

    .line 65
    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->unseqToSeq:[C

    int-to-char v3, v2

    aput-char v3, v1, v0

    add-int/lit8 v2, v2, 0x1

    .line 66
    iput v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nInUse:I

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private med3(CCC)C
    .locals 1

    if-le p1, p2, :cond_0

    goto :goto_0

    :cond_0
    move v0, p2

    move p2, p1

    move p1, v0

    :goto_0
    if-le p1, p3, :cond_1

    move p1, p3

    :cond_1
    if-le p2, p1, :cond_2

    move p1, p2

    :cond_2
    return p1
.end method

.method private moveToFrontCodeAndSend()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 878
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->origPtr:I

    const/16 v1, 0x18

    invoke-direct {p0, v1, v0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsPutIntVS(II)V

    .line 879
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->generateMTFValues()V

    .line 880
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->sendMTFValues()V

    return-void
.end method

.method private static panic()V
    .locals 2

    .line 55
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "panic"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private qSort3(III)V
    .locals 12

    const/16 v0, 0x3e8

    new-array v1, v0, [Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 1001
    new-instance v4, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;-><init>(Lorg/apache/tools/bzip2/CBZip2OutputStream$1;)V

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1006
    :cond_0
    aget-object v3, v1, v2

    iput p1, v3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->ll:I

    .line 1007
    aget-object p1, v1, v2

    iput p2, p1, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->hh:I

    .line 1008
    aget-object p1, v1, v2

    iput p3, p1, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->dd:I

    const/4 p1, 0x1

    const/4 p2, 0x1

    :cond_1
    :goto_1
    if-lez p2, :cond_f

    if-lt p2, v0, :cond_2

    .line 1013
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_2
    add-int/lit8 p2, p2, -0x1

    .line 1017
    aget-object p3, v1, p2

    iget p3, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->ll:I

    .line 1018
    aget-object v2, v1, p2

    iget v2, v2, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->hh:I

    .line 1019
    aget-object v3, v1, p2

    iget v3, v3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->dd:I

    sub-int v4, v2, p3

    const/16 v5, 0x14

    if-lt v4, v5, :cond_e

    const/16 v4, 0xa

    if-le v3, v4, :cond_3

    goto/16 :goto_7

    .line 1029
    :cond_3
    iget-object v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget-object v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v6, v5, p3

    add-int/2addr v6, v3

    add-int/2addr v6, p1

    aget-char v6, v4, v6

    aget v7, v5, v2

    add-int/2addr v7, v3

    add-int/2addr v7, p1

    aget-char v7, v4, v7

    add-int v8, p3, v2

    shr-int/2addr v8, p1

    aget v5, v5, v8

    add-int/2addr v5, v3

    add-int/2addr v5, p1

    aget-char v4, v4, v5

    invoke-direct {p0, v6, v7, v4}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->med3(CCC)C

    move-result v4

    move v5, p3

    move v7, v5

    move v6, v2

    move v8, v6

    :goto_2
    if-le v5, v6, :cond_4

    goto :goto_3

    .line 1041
    :cond_4
    iget-object v9, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget-object v10, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v11, v10, v5

    add-int/2addr v11, v3

    add-int/2addr v11, p1

    aget-char v9, v9, v11

    sub-int/2addr v9, v4

    if-nez v9, :cond_6

    .line 1044
    aget v9, v10, v5

    .line 1045
    aget v11, v10, v7

    aput v11, v10, v5

    .line 1046
    aput v9, v10, v7

    add-int/lit8 v7, v7, 0x1

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_6
    if-lez v9, :cond_5

    :goto_3
    if-le v5, v6, :cond_7

    goto :goto_4

    .line 1060
    :cond_7
    iget-object v9, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget-object v10, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v11, v10, v6

    add-int/2addr v11, v3

    add-int/2addr v11, p1

    aget-char v9, v9, v11

    sub-int/2addr v9, v4

    if-nez v9, :cond_9

    .line 1063
    aget v9, v10, v6

    .line 1064
    aget v11, v10, v8

    aput v11, v10, v6

    .line 1065
    aput v9, v10, v8

    add-int/lit8 v8, v8, -0x1

    :cond_8
    add-int/lit8 v6, v6, -0x1

    goto :goto_3

    :cond_9
    if-gez v9, :cond_8

    :goto_4
    if-le v5, v6, :cond_d

    if-ge v8, v7, :cond_a

    .line 1087
    aget-object v4, v1, p2

    iput p3, v4, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->ll:I

    .line 1088
    aget-object p3, v1, p2

    iput v2, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->hh:I

    .line 1089
    aget-object p3, v1, p2

    add-int/lit8 v3, v3, 0x1

    iput v3, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->dd:I

    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_1

    :cond_a
    sub-int v4, v7, p3

    sub-int v9, v5, v7

    if-ge v4, v9, :cond_b

    goto :goto_5

    :cond_b
    move v4, v9

    :goto_5
    sub-int v9, v5, v4

    .line 1095
    invoke-direct {p0, p3, v9, v4}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->vswap(III)V

    sub-int v4, v2, v8

    sub-int v6, v8, v6

    if-ge v4, v6, :cond_c

    goto :goto_6

    :cond_c
    move v4, v6

    :goto_6
    sub-int v8, v2, v4

    add-int/2addr v8, p1

    .line 1097
    invoke-direct {p0, v5, v8, v4}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->vswap(III)V

    add-int/2addr v5, p3

    sub-int/2addr v5, v7

    sub-int/2addr v5, p1

    sub-int v4, v2, v6

    add-int/2addr v4, p1

    .line 1102
    aget-object v6, v1, p2

    iput p3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->ll:I

    .line 1103
    aget-object p3, v1, p2

    iput v5, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->hh:I

    .line 1104
    aget-object p3, v1, p2

    iput v3, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->dd:I

    add-int/lit8 p2, p2, 0x1

    .line 1107
    aget-object p3, v1, p2

    add-int/2addr v5, p1

    iput v5, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->ll:I

    .line 1108
    aget-object p3, v1, p2

    add-int/lit8 v5, v4, -0x1

    iput v5, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->hh:I

    .line 1109
    aget-object p3, v1, p2

    add-int/lit8 v5, v3, 0x1

    iput v5, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->dd:I

    add-int/2addr p2, p1

    .line 1112
    aget-object p3, v1, p2

    iput v4, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->ll:I

    .line 1113
    aget-object p3, v1, p2

    iput v2, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->hh:I

    .line 1114
    aget-object p3, v1, p2

    iput v3, p3, Lorg/apache/tools/bzip2/CBZip2OutputStream$StackElem;->dd:I

    add-int/2addr p2, p1

    goto/16 :goto_1

    .line 1079
    :cond_d
    iget-object v9, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v10, v9, v5

    .line 1080
    aget v11, v9, v6

    aput v11, v9, v5

    .line 1081
    aput v10, v9, v6

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v6, v6, -0x1

    goto/16 :goto_2

    .line 1022
    :cond_e
    :goto_7
    invoke-direct {p0, p3, v2, v3}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->simpleSort(III)V

    .line 1023
    iget p3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    iget v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    if-le p3, v2, :cond_1

    iget-boolean p3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    if-eqz p3, :cond_1

    :cond_f
    return-void
.end method

.method private randomiseBlock()V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x100

    if-ge v1, v2, :cond_0

    .line 1319
    iget-object v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    aput-boolean v0, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1322
    :goto_1
    iget v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    if-gt v1, v4, :cond_3

    if-nez v2, :cond_1

    .line 1324
    sget-object v2, Lorg/apache/tools/bzip2/BZip2Constants;->rNums:[I

    aget v2, v2, v3

    int-to-char v2, v2

    add-int/lit8 v3, v3, 0x1

    const/16 v4, 0x200

    if-ne v3, v4, :cond_1

    const/4 v3, 0x0

    :cond_1
    add-int/lit8 v2, v2, -0x1

    .line 1331
    iget-object v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    add-int/lit8 v1, v1, 0x1

    aget-char v5, v4, v1

    const/4 v6, 0x1

    if-ne v2, v6, :cond_2

    const/4 v7, 0x1

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    xor-int/2addr v5, v7

    int-to-char v5, v5

    aput-char v5, v4, v1

    .line 1333
    iget-object v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    aget-char v5, v4, v1

    and-int/lit16 v5, v5, 0xff

    int-to-char v5, v5

    aput-char v5, v4, v1

    .line 1335
    iget-object v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    aget-char v4, v4, v1

    aput-boolean v6, v5, v4

    goto :goto_1

    :cond_3
    return-void
.end method

.method private sendMTFValues()V
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v6, p0

    .line 564
    const-class v0, I

    const/16 v1, 0x102

    const/4 v2, 0x6

    filled-new-array {v2, v1}, [I

    move-result-object v3

    const-class v4, C

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, [[C

    .line 570
    iget v3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nInUse:I

    const/4 v8, 0x2

    add-int/lit8 v9, v3, 0x2

    const/4 v10, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v11, 0xf

    if-ge v3, v2, :cond_1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v9, :cond_0

    .line 573
    aget-object v5, v7, v3

    aput-char v11, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 578
    :cond_1
    iget v3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nMTF:I

    if-gtz v3, :cond_2

    .line 579
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    .line 582
    :cond_2
    iget v3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nMTF:I

    const/16 v4, 0xc8

    if-ge v3, v4, :cond_3

    const/4 v14, 0x2

    goto :goto_2

    :cond_3
    const/16 v4, 0x258

    if-ge v3, v4, :cond_4

    const/4 v14, 0x3

    goto :goto_2

    :cond_4
    const/16 v4, 0x4b0

    if-ge v3, v4, :cond_5

    const/4 v14, 0x4

    goto :goto_2

    :cond_5
    const/16 v4, 0x960

    if-ge v3, v4, :cond_6

    const/4 v14, 0x5

    goto :goto_2

    :cond_6
    const/4 v14, 0x6

    .line 598
    :goto_2
    iget v3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nMTF:I

    move v4, v3

    move v3, v14

    const/4 v15, 0x0

    :goto_3
    const/4 v12, 0x1

    if-lez v3, :cond_b

    .line 601
    div-int v13, v4, v3

    add-int/lit8 v18, v15, -0x1

    move/from16 v1, v18

    const/4 v5, 0x0

    :goto_4
    if-ge v5, v13, :cond_7

    add-int/lit8 v2, v9, -0x1

    if-ge v1, v2, :cond_7

    add-int/lit8 v1, v1, 0x1

    .line 606
    iget-object v2, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v2, v2, v1

    add-int/2addr v5, v2

    const/4 v2, 0x6

    goto :goto_4

    :cond_7
    if-le v1, v15, :cond_8

    if-eq v3, v14, :cond_8

    if-eq v3, v12, :cond_8

    sub-int v2, v14, v3

    .line 609
    rem-int/2addr v2, v8

    if-ne v2, v12, :cond_8

    .line 611
    iget-object v2, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mtfFreq:[I

    aget v2, v2, v1

    sub-int/2addr v5, v2

    add-int/lit8 v1, v1, -0x1

    :cond_8
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v9, :cond_a

    if-lt v2, v15, :cond_9

    if-gt v2, v1, :cond_9

    add-int/lit8 v12, v3, -0x1

    .line 617
    aget-object v12, v7, v12

    aput-char v10, v12, v2

    goto :goto_6

    :cond_9
    add-int/lit8 v12, v3, -0x1

    .line 619
    aget-object v12, v7, v12

    aput-char v11, v12, v2

    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_a
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v15, v1, 0x1

    sub-int/2addr v4, v5

    const/16 v1, 0x102

    const/4 v2, 0x6

    goto :goto_3

    .line 629
    :cond_b
    filled-new-array {v2, v1}, [I

    move-result-object v3

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    new-array v3, v2, [I

    new-array v4, v2, [S

    const/4 v2, 0x0

    const/4 v13, 0x0

    :goto_7
    const/16 v15, 0x14

    const/4 v5, 0x4

    if-ge v2, v5, :cond_1a

    const/4 v5, 0x0

    :goto_8
    if-ge v5, v14, :cond_c

    .line 637
    aput v10, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_c
    const/4 v5, 0x0

    :goto_9
    if-ge v5, v14, :cond_e

    const/4 v13, 0x0

    :goto_a
    if-ge v13, v9, :cond_d

    .line 642
    aget-object v20, v1, v5

    aput v10, v20, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_a

    :cond_d
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_e
    const/4 v5, 0x0

    const/4 v13, 0x0

    .line 652
    :goto_b
    iget v11, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nMTF:I

    if-lt v5, v11, :cond_10

    const/4 v5, 0x0

    :goto_c
    if-ge v5, v14, :cond_f

    .line 726
    aget-object v11, v7, v5

    aget-object v8, v1, v5

    invoke-static {v11, v8, v9, v15}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->hbMakeCodeLengths([C[III)V

    add-int/lit8 v5, v5, 0x1

    const/4 v8, 0x2

    goto :goto_c

    :cond_f
    add-int/lit8 v2, v2, 0x1

    const/4 v8, 0x2

    const/16 v11, 0xf

    goto :goto_7

    :cond_10
    add-int/lit8 v8, v5, 0x32

    sub-int/2addr v8, v12

    if-lt v8, v11, :cond_11

    add-int/lit8 v8, v11, -0x1

    :cond_11
    const/4 v11, 0x0

    :goto_d
    if-ge v11, v14, :cond_12

    .line 665
    aput-short v10, v4, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_d

    :cond_12
    const/4 v11, 0x6

    if-ne v14, v11, :cond_14

    move v11, v5

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    :goto_e
    if-gt v11, v8, :cond_13

    .line 672
    iget-object v15, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aget-short v15, v15, v11

    .line 673
    aget-object v28, v7, v10

    aget-char v28, v28, v15

    add-int v10, v22, v28

    int-to-short v10, v10

    .line 674
    aget-object v22, v7, v12

    aget-char v22, v22, v15

    add-int v12, v23, v22

    int-to-short v12, v12

    const/16 v21, 0x2

    .line 675
    aget-object v22, v7, v21

    aget-char v22, v22, v15

    move/from16 v30, v2

    add-int v2, v24, v22

    int-to-short v2, v2

    const/16 v17, 0x3

    .line 676
    aget-object v22, v7, v17

    aget-char v22, v22, v15

    move/from16 v23, v2

    add-int v2, v25, v22

    int-to-short v2, v2

    const/16 v19, 0x4

    .line 677
    aget-object v22, v7, v19

    aget-char v22, v22, v15

    move/from16 v24, v2

    add-int v2, v26, v22

    int-to-short v2, v2

    const/16 v16, 0x5

    .line 678
    aget-object v22, v7, v16

    aget-char v15, v22, v15

    add-int v15, v27, v15

    int-to-short v15, v15

    add-int/lit8 v11, v11, 0x1

    move/from16 v26, v2

    move/from16 v22, v10

    move/from16 v27, v15

    move/from16 v25, v24

    move/from16 v2, v30

    const/4 v10, 0x0

    const/16 v15, 0x14

    move/from16 v24, v23

    move/from16 v23, v12

    const/4 v12, 0x1

    goto :goto_e

    :cond_13
    move/from16 v30, v2

    const/4 v2, 0x0

    aput-short v22, v4, v2

    const/4 v2, 0x1

    aput-short v23, v4, v2

    const/4 v2, 0x2

    aput-short v24, v4, v2

    const/4 v2, 0x3

    aput-short v25, v4, v2

    const/4 v2, 0x4

    aput-short v26, v4, v2

    const/4 v10, 0x5

    aput-short v27, v4, v10

    goto :goto_11

    :cond_14
    move/from16 v30, v2

    const/4 v2, 0x4

    move v10, v5

    :goto_f
    if-gt v10, v8, :cond_16

    .line 688
    iget-object v11, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aget-short v11, v11, v10

    const/4 v12, 0x0

    :goto_10
    if-ge v12, v14, :cond_15

    .line 690
    aget-short v15, v4, v12

    aget-object v19, v7, v12

    aget-char v19, v19, v11

    add-int v15, v15, v19

    int-to-short v15, v15

    aput-short v15, v4, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_10

    :cond_15
    add-int/lit8 v10, v10, 0x1

    goto :goto_f

    :cond_16
    :goto_11
    const v10, 0x3b9ac9ff

    const/4 v11, -0x1

    const/4 v10, 0x0

    const v11, 0x3b9ac9ff

    const/4 v12, -0x1

    :goto_12
    if-ge v10, v14, :cond_18

    .line 702
    aget-short v15, v4, v10

    if-ge v15, v11, :cond_17

    .line 703
    aget-short v11, v4, v10

    move v12, v10

    :cond_17
    add-int/lit8 v10, v10, 0x1

    goto :goto_12

    .line 708
    :cond_18
    aget v10, v3, v12

    const/4 v11, 0x1

    add-int/2addr v10, v11

    aput v10, v3, v12

    .line 709
    iget-object v10, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selector:[C

    int-to-char v11, v12

    aput-char v11, v10, v13

    add-int/lit8 v13, v13, 0x1

    :goto_13
    if-gt v5, v8, :cond_19

    .line 716
    aget-object v10, v1, v12

    iget-object v11, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aget-short v11, v11, v5

    aget v15, v10, v11

    const/16 v19, 0x1

    add-int/lit8 v15, v15, 0x1

    aput v15, v10, v11

    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    :cond_19
    add-int/lit8 v5, v8, 0x1

    move/from16 v2, v30

    const/4 v8, 0x2

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v15, 0x14

    goto/16 :goto_b

    :cond_1a
    const/4 v1, 0x0

    .line 730
    check-cast v1, [[I

    const/16 v1, 0x8

    if-lt v14, v1, :cond_1b

    .line 735
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_1b
    const v1, 0x8000

    if-ge v13, v1, :cond_1c

    const/16 v1, 0x4652

    if-le v13, v1, :cond_1d

    .line 738
    :cond_1c
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_1d
    const/4 v1, 0x6

    new-array v2, v1, [C

    const/4 v1, 0x0

    :goto_14
    if-ge v1, v14, :cond_1e

    int-to-char v3, v1

    .line 747
    aput-char v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_1e
    const/4 v1, 0x0

    :goto_15
    if-ge v1, v13, :cond_20

    .line 750
    iget-object v3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selector:[C

    aget-char v3, v3, v1

    const/16 v29, 0x0

    .line 752
    aget-char v4, v2, v29

    const/4 v5, 0x0

    :goto_16
    if-eq v3, v4, :cond_1f

    add-int/lit8 v5, v5, 0x1

    .line 756
    aget-char v8, v2, v5

    .line 757
    aput-char v4, v2, v5

    move v4, v8

    goto :goto_16

    :cond_1f
    aput-char v4, v2, v29

    .line 760
    iget-object v3, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selectorMtf:[C

    int-to-char v4, v5

    aput-char v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_20
    const/16 v1, 0x102

    const/4 v3, 0x6

    .line 764
    filled-new-array {v3, v1}, [I

    move-result-object v1

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [[I

    const/4 v10, 0x0

    :goto_17
    if-ge v10, v14, :cond_26

    const/16 v0, 0x20

    const/4 v0, 0x0

    const/16 v3, 0x20

    const/4 v4, 0x0

    :goto_18
    if-ge v0, v9, :cond_23

    .line 771
    aget-object v1, v7, v10

    aget-char v1, v1, v0

    if-le v1, v4, :cond_21

    .line 772
    aget-object v1, v7, v10

    aget-char v4, v1, v0

    .line 774
    :cond_21
    aget-object v1, v7, v10

    aget-char v1, v1, v0

    if-ge v1, v3, :cond_22

    .line 775
    aget-object v1, v7, v10

    aget-char v3, v1, v0

    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_23
    const/16 v11, 0x14

    if-le v4, v11, :cond_24

    .line 779
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_24
    const/4 v0, 0x1

    if-ge v3, v0, :cond_25

    .line 782
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    .line 784
    :cond_25
    aget-object v1, v8, v10

    aget-object v2, v7, v10

    move-object/from16 v0, p0

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->hbAssignCodes([I[CIII)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_17

    :cond_26
    const/16 v0, 0x10

    new-array v1, v0, [Z

    const/4 v2, 0x0

    :goto_19
    if-ge v2, v0, :cond_29

    const/4 v3, 0x0

    .line 791
    aput-boolean v3, v1, v2

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v0, :cond_28

    .line 793
    iget-object v4, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    mul-int/lit8 v5, v2, 0x10

    add-int/2addr v5, v3

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_27

    const/4 v4, 0x1

    .line 794
    aput-boolean v4, v1, v2

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    .line 799
    :cond_29
    iget v2, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    const/4 v2, 0x0

    :goto_1b
    if-ge v2, v0, :cond_2b

    .line 801
    aget-boolean v3, v1, v2

    if-eqz v3, :cond_2a

    const/4 v3, 0x1

    .line 802
    invoke-direct {v6, v3, v3}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    goto :goto_1c

    :cond_2a
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 804
    invoke-direct {v6, v3, v4}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    :goto_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :cond_2b
    const/4 v2, 0x0

    :goto_1d
    if-ge v2, v0, :cond_2e

    .line 809
    aget-boolean v3, v1, v2

    if-eqz v3, :cond_2d

    const/4 v3, 0x0

    :goto_1e
    if-ge v3, v0, :cond_2d

    .line 811
    iget-object v4, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    mul-int/lit8 v5, v2, 0x10

    add-int/2addr v5, v3

    aget-boolean v4, v4, v5

    if-eqz v4, :cond_2c

    const/4 v4, 0x1

    .line 812
    invoke-direct {v6, v4, v4}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    goto :goto_1f

    :cond_2c
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 814
    invoke-direct {v6, v4, v5}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    :goto_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 823
    :cond_2e
    iget v0, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    const/4 v1, 0x3

    .line 824
    invoke-direct {v6, v1, v14}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    const/16 v0, 0xf

    .line 825
    invoke-direct {v6, v0, v13}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    const/4 v0, 0x0

    :goto_20
    if-ge v0, v13, :cond_30

    const/4 v1, 0x0

    .line 827
    :goto_21
    iget-object v2, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selectorMtf:[C

    aget-char v2, v2, v0

    if-ge v1, v2, :cond_2f

    const/4 v2, 0x1

    .line 828
    invoke-direct {v6, v2, v2}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    :cond_2f
    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 830
    invoke-direct {v6, v2, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_30
    const/4 v1, 0x0

    .line 834
    iget v0, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    const/4 v0, 0x0

    :goto_22
    if-ge v0, v14, :cond_34

    .line 837
    aget-object v2, v7, v0

    aget-char v2, v2, v1

    const/4 v1, 0x5

    .line 838
    invoke-direct {v6, v1, v2}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    move v3, v2

    const/4 v2, 0x0

    :goto_23
    if-ge v2, v9, :cond_33

    .line 840
    :goto_24
    aget-object v4, v7, v0

    aget-char v4, v4, v2

    if-ge v3, v4, :cond_31

    const/4 v4, 0x2

    .line 841
    invoke-direct {v6, v4, v4}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    :cond_31
    const/4 v4, 0x2

    .line 844
    :goto_25
    aget-object v5, v7, v0

    aget-char v5, v5, v2

    if-le v3, v5, :cond_32

    const/4 v5, 0x3

    .line 845
    invoke-direct {v6, v4, v5}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v3, v3, -0x1

    goto :goto_25

    :cond_32
    const/4 v5, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x1

    .line 848
    invoke-direct {v6, v11, v10}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    :cond_33
    const/4 v4, 0x2

    const/4 v5, 0x3

    const/4 v10, 0x0

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    goto :goto_22

    :cond_34
    const/4 v10, 0x0

    .line 853
    iget v0, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bytesOut:I

    const/4 v0, 0x0

    .line 857
    :goto_26
    iget v1, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->nMTF:I

    if-lt v10, v1, :cond_36

    if-eq v0, v13, :cond_35

    .line 873
    invoke-static {}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->panic()V

    :cond_35
    return-void

    :cond_36
    add-int/lit8 v2, v10, 0x32

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-lt v2, v1, :cond_37

    add-int/lit8 v2, v1, -0x1

    :cond_37
    :goto_27
    if-gt v10, v2, :cond_38

    .line 865
    iget-object v1, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->selector:[C

    aget-char v4, v1, v0

    aget-object v4, v7, v4

    iget-object v5, v6, Lorg/apache/tools/bzip2/CBZip2OutputStream;->szptr:[S

    aget-short v9, v5, v10

    aget-char v4, v4, v9

    aget-char v1, v1, v0

    aget-object v1, v8, v1

    aget-short v5, v5, v10

    aget v1, v1, v5

    invoke-direct {v6, v4, v1}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsW(II)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_27

    :cond_38
    add-int/lit8 v10, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_26
.end method

.method private simpleSort(III)V
    .locals 9

    sub-int v0, p2, p1

    add-int/lit8 v0, v0, 0x1

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 895
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->incs:[I

    aget v2, v2, v1

    if-ge v2, v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_c

    .line 901
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->incs:[I

    aget v0, v0, v1

    add-int v2, p1, v0

    move v3, v2

    :cond_2
    if-le v3, p2, :cond_3

    goto :goto_6

    .line 909
    :cond_3
    iget-object v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v4, v4, v3

    move v5, v3

    .line 911
    :goto_2
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    sub-int v7, v5, v0

    aget v6, v6, v7

    add-int/2addr v6, p3

    add-int v8, v4, p3

    invoke-direct {p0, v6, v8}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->fullGtU(II)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 912
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v8, v6, v7

    aput v8, v6, v5

    add-int/lit8 v5, v2, -0x1

    if-gt v7, v5, :cond_4

    move v5, v7

    goto :goto_3

    :cond_4
    move v5, v7

    goto :goto_2

    .line 918
    :cond_5
    :goto_3
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aput v4, v6, v5

    add-int/lit8 v3, v3, 0x1

    if-le v3, p2, :cond_6

    goto :goto_6

    .line 925
    :cond_6
    aget v4, v6, v3

    move v5, v3

    .line 927
    :goto_4
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    sub-int v7, v5, v0

    aget v6, v6, v7

    add-int/2addr v6, p3

    add-int v8, v4, p3

    invoke-direct {p0, v6, v8}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->fullGtU(II)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 928
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v8, v6, v7

    aput v8, v6, v5

    add-int/lit8 v5, v2, -0x1

    if-gt v7, v5, :cond_7

    move v5, v7

    goto :goto_5

    :cond_7
    move v5, v7

    goto :goto_4

    .line 934
    :cond_8
    :goto_5
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aput v4, v6, v5

    add-int/lit8 v3, v3, 0x1

    if-le v3, p2, :cond_9

    :goto_6
    goto :goto_1

    .line 941
    :cond_9
    aget v4, v6, v3

    move v5, v3

    .line 943
    :goto_7
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    sub-int v7, v5, v0

    aget v6, v6, v7

    add-int/2addr v6, p3

    add-int v8, v4, p3

    invoke-direct {p0, v6, v8}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->fullGtU(II)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 944
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v8, v6, v7

    aput v8, v6, v5

    add-int/lit8 v5, v2, -0x1

    if-gt v7, v5, :cond_a

    move v5, v7

    goto :goto_8

    :cond_a
    move v5, v7

    goto :goto_7

    .line 950
    :cond_b
    :goto_8
    iget-object v6, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aput v4, v6, v5

    add-int/lit8 v3, v3, 0x1

    .line 953
    iget v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workDone:I

    iget v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->workLimit:I

    if-le v4, v5, :cond_2

    iget-boolean v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->firstAttempt:Z

    if-eqz v4, :cond_2

    :cond_c
    return-void
.end method

.method private vswap(III)V
    .locals 3

    :goto_0
    if-lez p3, :cond_0

    .line 963
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->zptr:[I

    aget v1, v0, p1

    .line 964
    aget v2, v0, p2

    aput v2, v0, p1

    .line 965
    aput v1, v0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeRun()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->allowableBlockSize:I

    if-ge v0, v1, :cond_4

    .line 329
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 v2, 0x1

    aput-boolean v2, v0, v1

    const/4 v0, 0x0

    .line 330
    :goto_0
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    if-ge v0, v1, :cond_0

    .line 331
    iget-object v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->mCrc:Lorg/apache/tools/bzip2/CRC;

    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    int-to-char v3, v3

    invoke-virtual {v1, v3}, Lorg/apache/tools/bzip2/CRC;->updateCRC(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-eq v1, v2, :cond_3

    const/4 v0, 0x2

    if-eq v1, v0, :cond_2

    const/4 v0, 0x3

    if-eq v1, v0, :cond_1

    .line 353
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->inUse:[Z

    add-int/lit8 v3, v1, -0x4

    aput-boolean v2, v0, v3

    .line 354
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 355
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v4, v3, 0x1

    iget v5, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    int-to-char v6, v5

    aput-char v6, v0, v4

    add-int/2addr v3, v2

    .line 356
    iput v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 357
    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v4, v3, 0x1

    int-to-char v6, v5

    aput-char v6, v0, v4

    add-int/2addr v3, v2

    .line 358
    iput v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 359
    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v4, v3, 0x1

    int-to-char v6, v5

    aput-char v6, v0, v4

    add-int/2addr v3, v2

    .line 360
    iput v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 361
    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v4, v3, 0x1

    int-to-char v5, v5

    aput-char v5, v0, v4

    add-int/2addr v3, v2

    .line 362
    iput v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 363
    iget v3, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v3, v2

    add-int/lit8 v1, v1, -0x4

    int-to-char v1, v1

    aput-char v1, v0, v3

    goto :goto_1

    .line 345
    :cond_1
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 346
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v3, v1, 0x1

    iget v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    int-to-char v5, v4

    aput-char v5, v0, v3

    add-int/2addr v1, v2

    .line 347
    iput v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 348
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v3, v1, 0x1

    int-to-char v5, v4

    aput-char v5, v0, v3

    add-int/2addr v1, v2

    .line 349
    iput v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 350
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v1, v2

    int-to-char v2, v4

    aput-char v2, v0, v1

    goto :goto_1

    .line 339
    :cond_2
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 340
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/lit8 v3, v1, 0x1

    iget v4, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    int-to-char v5, v4

    aput-char v5, v0, v3

    add-int/2addr v1, v2

    .line 341
    iput v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 342
    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v1, v2

    int-to-char v2, v4

    aput-char v2, v0, v1

    goto :goto_1

    .line 335
    :cond_3
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v0, v2

    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    .line 336
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->block:[C

    iget v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->last:I

    add-int/2addr v1, v2

    iget v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    int-to-char v2, v2

    aput-char v2, v0, v1

    goto :goto_1

    .line 367
    :cond_4
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->endBlock()V

    .line 368
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->initBlock()V

    .line 369
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->writeRun()V

    :goto_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    iget-boolean v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 385
    :cond_0
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    if-lez v0, :cond_1

    .line 386
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->writeRun()V

    :cond_1
    const/4 v0, -0x1

    .line 388
    iput v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    .line 389
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->endBlock()V

    .line 390
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->endCompression()V

    const/4 v0, 0x1

    .line 391
    iput-boolean v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->closed:Z

    .line 392
    invoke-super {p0}, Ljava/io/OutputStream;->close()V

    .line 393
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 376
    invoke-virtual {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->close()V

    .line 377
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    invoke-super {p0}, Ljava/io/OutputStream;->flush()V

    .line 398
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->bsStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/lit16 p1, p1, 0x100

    .line 307
    rem-int/lit16 p1, p1, 0x100

    .line 308
    iget v0, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    if-ne v0, p1, :cond_0

    .line 310
    iget p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    .line 311
    iget p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    const/16 v0, 0xfe

    if-le p1, v0, :cond_2

    .line 312
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->writeRun()V

    .line 313
    iput v1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    const/4 p1, 0x0

    .line 314
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    goto :goto_0

    .line 317
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/bzip2/CBZip2OutputStream;->writeRun()V

    .line 318
    iput v2, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    .line 319
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    goto :goto_0

    .line 322
    :cond_1
    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->currentChar:I

    .line 323
    iget p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    add-int/2addr p1, v2

    iput p1, p0, Lorg/apache/tools/bzip2/CBZip2OutputStream;->runLength:I

    :cond_2
    :goto_0
    return-void
.end method
