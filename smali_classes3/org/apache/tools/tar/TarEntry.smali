.class public Lorg/apache/tools/tar/TarEntry;
.super Ljava/lang/Object;
.source "TarEntry.java"

# interfaces
.implements Lorg/apache/tools/tar/TarConstants;


# static fields
.field public static final DEFAULT_DIR_MODE:I = 0x41ed

.field public static final DEFAULT_FILE_MODE:I = 0x81a4

.field public static final MAX_NAMELEN:I = 0x1f

.field public static final MILLIS_PER_SECOND:I = 0x3e8


# instance fields
.field private devMajor:I

.field private devMinor:I

.field private file:Ljava/io/File;

.field private groupId:I

.field private groupName:Ljava/lang/StringBuffer;

.field private linkFlag:B

.field private linkName:Ljava/lang/StringBuffer;

.field private magic:Ljava/lang/StringBuffer;

.field private modTime:J

.field private mode:I

.field private name:Ljava/lang/StringBuffer;

.field private size:J

.field private userId:I

.field private userName:Ljava/lang/StringBuffer;


# direct methods
.method private constructor <init>()V
    .locals 5

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "ustar"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->magic:Ljava/lang/StringBuffer;

    .line 139
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    .line 140
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->linkName:Ljava/lang/StringBuffer;

    const-string v0, ""

    const-string v1, "user.name"

    .line 142
    invoke-static {v1, v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1f

    const/4 v4, 0x0

    if-le v2, v3, :cond_0

    .line 145
    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 148
    :cond_0
    iput v4, p0, Lorg/apache/tools/tar/TarEntry;->userId:I

    .line 149
    iput v4, p0, Lorg/apache/tools/tar/TarEntry;->groupId:I

    .line 150
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/apache/tools/tar/TarEntry;->userName:Ljava/lang/StringBuffer;

    .line 151
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/apache/tools/tar/TarEntry;->groupName:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    .line 152
    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 7

    .line 201
    invoke-direct {p0}, Lorg/apache/tools/tar/TarEntry;-><init>()V

    .line 203
    iput-object p1, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    .line 205
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "os.name"

    .line 206
    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_3

    const-string v4, "windows"

    .line 213
    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/16 v5, 0x3a

    if-eqz v4, :cond_2

    .line 214
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x2

    if-le v1, v4, :cond_3

    .line 215
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 216
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v5, :cond_3

    const/16 v5, 0x61

    if-lt v1, v5, :cond_0

    const/16 v5, 0x7a

    if-le v1, v5, :cond_1

    :cond_0
    const/16 v5, 0x41

    if-lt v1, v5, :cond_3

    const/16 v5, 0x5a

    if-gt v1, v5, :cond_3

    .line 221
    :cond_1
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v4, "netware"

    .line 224
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v4, -0x1

    if-le v1, v4, :cond_3

    .line 225
    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v4, :cond_3

    add-int/2addr v1, v3

    .line 227
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 232
    :cond_3
    :goto_0
    sget-char v1, Ljava/io/File;->separatorChar:C

    const/16 v4, 0x2f

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    :goto_1
    const-string v1, "/"

    .line 237
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 238
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 241
    :cond_4
    new-instance v5, Ljava/lang/StringBuffer;

    const-string v6, ""

    invoke-direct {v5, v6}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lorg/apache/tools/tar/TarEntry;->linkName:Ljava/lang/StringBuffer;

    .line 242
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v5, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    .line 244
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 v0, 0x41ed

    .line 245
    iput v0, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    const/16 v0, 0x35

    .line 246
    iput-byte v0, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    .line 248
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v0

    if-eq v0, v4, :cond_6

    .line 249
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_5
    const v0, 0x81a4

    .line 252
    iput v0, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    const/16 v0, 0x30

    .line 253
    iput-byte v0, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    .line 256
    :cond_6
    :goto_2
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/tar/TarEntry;->size:J

    .line 257
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    const-wide/16 v3, 0x3e8

    div-long/2addr v0, v3

    iput-wide v0, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    .line 258
    iput v2, p0, Lorg/apache/tools/tar/TarEntry;->devMajor:I

    .line 259
    iput v2, p0, Lorg/apache/tools/tar/TarEntry;->devMinor:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 6

    .line 162
    invoke-direct {p0}, Lorg/apache/tools/tar/TarEntry;-><init>()V

    const-string v0, "/"

    .line 164
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    .line 166
    iput v1, p0, Lorg/apache/tools/tar/TarEntry;->devMajor:I

    .line 167
    iput v1, p0, Lorg/apache/tools/tar/TarEntry;->devMinor:I

    .line 168
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_0

    const/16 p1, 0x41ed

    goto :goto_0

    :cond_0
    const p1, 0x81a4

    .line 169
    :goto_0
    iput p1, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    if-eqz v0, :cond_1

    const/16 p1, 0x35

    goto :goto_1

    :cond_1
    const/16 p1, 0x30

    .line 170
    :goto_1
    iput-byte p1, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    .line 171
    iput v1, p0, Lorg/apache/tools/tar/TarEntry;->userId:I

    .line 172
    iput v1, p0, Lorg/apache/tools/tar/TarEntry;->groupId:I

    const-wide/16 v2, 0x0

    .line 173
    iput-wide v2, p0, Lorg/apache/tools/tar/TarEntry;->size:J

    .line 174
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iput-wide v2, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    .line 175
    new-instance p1, Ljava/lang/StringBuffer;

    const-string v0, ""

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/apache/tools/tar/TarEntry;->linkName:Ljava/lang/StringBuffer;

    .line 176
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/apache/tools/tar/TarEntry;->userName:Ljava/lang/StringBuffer;

    .line 177
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/apache/tools/tar/TarEntry;->groupName:Ljava/lang/StringBuffer;

    .line 178
    iput v1, p0, Lorg/apache/tools/tar/TarEntry;->devMajor:I

    .line 179
    iput v1, p0, Lorg/apache/tools/tar/TarEntry;->devMinor:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;B)V
    .locals 0

    .line 190
    invoke-direct {p0, p1}, Lorg/apache/tools/tar/TarEntry;-><init>(Ljava/lang/String;)V

    .line 191
    iput-byte p2, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 269
    invoke-direct {p0}, Lorg/apache/tools/tar/TarEntry;-><init>()V

    .line 270
    invoke-virtual {p0, p1}, Lorg/apache/tools/tar/TarEntry;->parseTarHeader([B)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-eqz p1, :cond_1

    .line 292
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    check-cast p1, Lorg/apache/tools/tar/TarEntry;

    invoke-virtual {p0, p1}, Lorg/apache/tools/tar/TarEntry;->equals(Lorg/apache/tools/tar/TarEntry;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public equals(Lorg/apache/tools/tar/TarEntry;)Z
    .locals 1

    .line 281
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getDirectoryEntries()[Lorg/apache/tools/tar/TarEntry;
    .locals 7

    .line 552
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 556
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 557
    array-length v2, v0

    new-array v2, v2, [Lorg/apache/tools/tar/TarEntry;

    .line 559
    :goto_0
    array-length v3, v0

    if-ge v1, v3, :cond_1

    .line 560
    new-instance v3, Lorg/apache/tools/tar/TarEntry;

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    aget-object v6, v0, v1

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/apache/tools/tar/TarEntry;-><init>(Ljava/io/File;)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v2

    :cond_2
    :goto_1
    new-array v0, v1, [Lorg/apache/tools/tar/TarEntry;

    return-object v0
.end method

.method public getFile()Ljava/io/File;
    .locals 1

    .line 483
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    return-object v0
.end method

.method public getGroupId()I
    .locals 1

    .line 379
    iget v0, p0, Lorg/apache/tools/tar/TarEntry;->groupId:I

    return v0
.end method

.method public getGroupName()Ljava/lang/String;
    .locals 1

    .line 415
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->groupName:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLinkName()Ljava/lang/String;
    .locals 1

    .line 352
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->linkName:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getModTime()Ljava/util/Date;
    .locals 5

    .line 474
    new-instance v0, Ljava/util/Date;

    iget-wide v1, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 492
    iget v0, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 325
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSize()J
    .locals 2

    .line 501
    iget-wide v0, p0, Lorg/apache/tools/tar/TarEntry;->size:J

    return-wide v0
.end method

.method public getUserId()I
    .locals 1

    .line 361
    iget v0, p0, Lorg/apache/tools/tar/TarEntry;->userId:I

    return v0
.end method

.method public getUserName()Ljava/lang/String;
    .locals 1

    .line 397
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->userName:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 304
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public isDescendent(Lorg/apache/tools/tar/TarEntry;)Z
    .locals 1

    .line 316
    invoke-virtual {p1}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isDirectory()Z
    .locals 3

    .line 530
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->file:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 531
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    return v0

    .line 534
    :cond_0
    iget-byte v0, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    const/16 v1, 0x35

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    return v2

    .line 538
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/tar/TarEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public isGNULongNameEntry()Z
    .locals 2

    .line 520
    iget-byte v0, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "././@LongLink"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public parseTarHeader([B)V
    .locals 5

    const/16 v0, 0x64

    const/4 v1, 0x0

    .line 612
    invoke-static {p1, v1, v0}, Lorg/apache/tools/tar/TarUtils;->parseName([BII)Ljava/lang/StringBuffer;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    const/16 v1, 0x8

    .line 614
    invoke-static {p1, v0, v1}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v2

    long-to-int v3, v2

    iput v3, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    const/16 v2, 0x6c

    .line 616
    invoke-static {p1, v2, v1}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v2

    long-to-int v3, v2

    iput v3, p0, Lorg/apache/tools/tar/TarEntry;->userId:I

    const/16 v2, 0x74

    .line 618
    invoke-static {p1, v2, v1}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v2

    long-to-int v3, v2

    iput v3, p0, Lorg/apache/tools/tar/TarEntry;->groupId:I

    const/16 v2, 0xc

    const/16 v3, 0x7c

    .line 620
    invoke-static {p1, v3, v2}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/apache/tools/tar/TarEntry;->size:J

    const/16 v3, 0x88

    .line 622
    invoke-static {p1, v3, v2}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    const/16 v2, 0x9c

    .line 625
    aget-byte v2, p1, v2

    iput-byte v2, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    const/16 v2, 0x9d

    .line 626
    invoke-static {p1, v2, v0}, Lorg/apache/tools/tar/TarUtils;->parseName([BII)Ljava/lang/StringBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->linkName:Ljava/lang/StringBuffer;

    const/16 v0, 0x101

    .line 628
    invoke-static {p1, v0, v1}, Lorg/apache/tools/tar/TarUtils;->parseName([BII)Ljava/lang/StringBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->magic:Ljava/lang/StringBuffer;

    const/16 v0, 0x20

    const/16 v2, 0x109

    .line 630
    invoke-static {p1, v2, v0}, Lorg/apache/tools/tar/TarUtils;->parseName([BII)Ljava/lang/StringBuffer;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/tar/TarEntry;->userName:Ljava/lang/StringBuffer;

    const/16 v2, 0x129

    .line 632
    invoke-static {p1, v2, v0}, Lorg/apache/tools/tar/TarUtils;->parseName([BII)Ljava/lang/StringBuffer;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->groupName:Ljava/lang/StringBuffer;

    const/16 v0, 0x149

    .line 634
    invoke-static {p1, v0, v1}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v2

    long-to-int v0, v2

    iput v0, p0, Lorg/apache/tools/tar/TarEntry;->devMajor:I

    const/16 v0, 0x151

    .line 636
    invoke-static {p1, v0, v1}, Lorg/apache/tools/tar/TarUtils;->parseOctal([BII)J

    move-result-wide v0

    long-to-int p1, v0

    iput p1, p0, Lorg/apache/tools/tar/TarEntry;->devMinor:I

    return-void
.end method

.method public setGroupId(I)V
    .locals 0

    .line 388
    iput p1, p0, Lorg/apache/tools/tar/TarEntry;->groupId:I

    return-void
.end method

.method public setGroupName(Ljava/lang/String;)V
    .locals 1

    .line 424
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->groupName:Ljava/lang/StringBuffer;

    return-void
.end method

.method public setIds(II)V
    .locals 0

    .line 434
    invoke-virtual {p0, p1}, Lorg/apache/tools/tar/TarEntry;->setUserId(I)V

    .line 435
    invoke-virtual {p0, p2}, Lorg/apache/tools/tar/TarEntry;->setGroupId(I)V

    return-void
.end method

.method public setModTime(J)V
    .locals 2

    const-wide/16 v0, 0x3e8

    .line 456
    div-long/2addr p1, v0

    iput-wide p1, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    return-void
.end method

.method public setModTime(Ljava/util/Date;)V
    .locals 4

    .line 465
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iput-wide v0, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    return-void
.end method

.method public setMode(I)V
    .locals 0

    .line 343
    iput p1, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 334
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    return-void
.end method

.method public setNames(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 445
    invoke-virtual {p0, p1}, Lorg/apache/tools/tar/TarEntry;->setUserName(Ljava/lang/String;)V

    .line 446
    invoke-virtual {p0, p2}, Lorg/apache/tools/tar/TarEntry;->setGroupName(Ljava/lang/String;)V

    return-void
.end method

.method public setSize(J)V
    .locals 0

    .line 510
    iput-wide p1, p0, Lorg/apache/tools/tar/TarEntry;->size:J

    return-void
.end method

.method public setUserId(I)V
    .locals 0

    .line 370
    iput p1, p0, Lorg/apache/tools/tar/TarEntry;->userId:I

    return-void
.end method

.method public setUserName(Ljava/lang/String;)V
    .locals 1

    .line 406
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0, p1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/apache/tools/tar/TarEntry;->userName:Ljava/lang/StringBuffer;

    return-void
.end method

.method public writeEntryHeader([B)V
    .locals 8

    .line 574
    iget-object v0, p0, Lorg/apache/tools/tar/TarEntry;->name:Ljava/lang/StringBuffer;

    const/16 v1, 0x64

    const/4 v2, 0x0

    invoke-static {v0, p1, v2, v1}, Lorg/apache/tools/tar/TarUtils;->getNameBytes(Ljava/lang/StringBuffer;[BII)I

    move-result v0

    .line 575
    iget v3, p0, Lorg/apache/tools/tar/TarEntry;->mode:I

    int-to-long v3, v3

    const/16 v5, 0x8

    invoke-static {v3, v4, p1, v0, v5}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    move-result v0

    .line 576
    iget v3, p0, Lorg/apache/tools/tar/TarEntry;->userId:I

    int-to-long v3, v3

    invoke-static {v3, v4, p1, v0, v5}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    move-result v0

    .line 577
    iget v3, p0, Lorg/apache/tools/tar/TarEntry;->groupId:I

    int-to-long v3, v3

    invoke-static {v3, v4, p1, v0, v5}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    move-result v0

    .line 578
    iget-wide v3, p0, Lorg/apache/tools/tar/TarEntry;->size:J

    const/16 v6, 0xc

    invoke-static {v3, v4, p1, v0, v6}, Lorg/apache/tools/tar/TarUtils;->getLongOctalBytes(J[BII)I

    move-result v0

    .line 579
    iget-wide v3, p0, Lorg/apache/tools/tar/TarEntry;->modTime:J

    invoke-static {v3, v4, p1, v0, v6}, Lorg/apache/tools/tar/TarUtils;->getLongOctalBytes(J[BII)I

    move-result v0

    move v4, v0

    const/4 v3, 0x0

    :goto_0
    const/16 v6, 0x20

    if-ge v3, v5, :cond_0

    add-int/lit8 v7, v4, 0x1

    .line 584
    aput-byte v6, p1, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v7

    goto :goto_0

    :cond_0
    add-int/lit8 v3, v4, 0x1

    .line 587
    iget-byte v7, p0, Lorg/apache/tools/tar/TarEntry;->linkFlag:B

    aput-byte v7, p1, v4

    .line 588
    iget-object v4, p0, Lorg/apache/tools/tar/TarEntry;->linkName:Ljava/lang/StringBuffer;

    invoke-static {v4, p1, v3, v1}, Lorg/apache/tools/tar/TarUtils;->getNameBytes(Ljava/lang/StringBuffer;[BII)I

    move-result v1

    .line 589
    iget-object v3, p0, Lorg/apache/tools/tar/TarEntry;->magic:Ljava/lang/StringBuffer;

    invoke-static {v3, p1, v1, v5}, Lorg/apache/tools/tar/TarUtils;->getNameBytes(Ljava/lang/StringBuffer;[BII)I

    move-result v1

    .line 590
    iget-object v3, p0, Lorg/apache/tools/tar/TarEntry;->userName:Ljava/lang/StringBuffer;

    invoke-static {v3, p1, v1, v6}, Lorg/apache/tools/tar/TarUtils;->getNameBytes(Ljava/lang/StringBuffer;[BII)I

    move-result v1

    .line 591
    iget-object v3, p0, Lorg/apache/tools/tar/TarEntry;->groupName:Ljava/lang/StringBuffer;

    invoke-static {v3, p1, v1, v6}, Lorg/apache/tools/tar/TarUtils;->getNameBytes(Ljava/lang/StringBuffer;[BII)I

    move-result v1

    .line 592
    iget v3, p0, Lorg/apache/tools/tar/TarEntry;->devMajor:I

    int-to-long v3, v3

    invoke-static {v3, v4, p1, v1, v5}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    move-result v1

    .line 593
    iget v3, p0, Lorg/apache/tools/tar/TarEntry;->devMinor:I

    int-to-long v3, v3

    invoke-static {v3, v4, p1, v1, v5}, Lorg/apache/tools/tar/TarUtils;->getOctalBytes(J[BII)I

    move-result v1

    .line 595
    :goto_1
    array-length v3, p1

    if-ge v1, v3, :cond_1

    add-int/lit8 v3, v1, 0x1

    .line 596
    aput-byte v2, p1, v1

    move v1, v3

    goto :goto_1

    .line 599
    :cond_1
    invoke-static {p1}, Lorg/apache/tools/tar/TarUtils;->computeCheckSum([B)J

    move-result-wide v1

    .line 601
    invoke-static {v1, v2, p1, v0, v5}, Lorg/apache/tools/tar/TarUtils;->getCheckSumOctalBytes(J[BII)I

    return-void
.end method
