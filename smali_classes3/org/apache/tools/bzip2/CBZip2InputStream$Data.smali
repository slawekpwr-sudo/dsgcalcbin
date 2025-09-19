.class final Lorg/apache/tools/bzip2/CBZip2InputStream$Data;
.super Ljava/lang/Object;
.source "CBZip2InputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/bzip2/CBZip2InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Data"
.end annotation


# instance fields
.field final base:[[I

.field final cftab:[I

.field final getAndMoveToFrontDecode_yy:[C

.field final inUse:[Z

.field final limit:[[I

.field ll8:[B

.field final minLens:[I

.field final perm:[[I

.field final recvDecodingTables_pos:[B

.field final selector:[B

.field final selectorMtf:[B

.field final seqToUnseq:[B

.field final temp_charArray2d:[[C

.field tt:[I

.field final unzftab:[I


# direct methods
.method constructor <init>(I)V
    .locals 5

    .line 947
    const-class v0, I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x100

    new-array v2, v1, [Z

    .line 916
    iput-object v2, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->inUse:[Z

    new-array v2, v1, [B

    .line 918
    iput-object v2, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->seqToUnseq:[B

    const/16 v2, 0x4652

    new-array v3, v2, [B

    .line 919
    iput-object v3, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->selector:[B

    new-array v2, v2, [B

    .line 920
    iput-object v2, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->selectorMtf:[B

    new-array v2, v1, [I

    .line 926
    iput-object v2, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->unzftab:[I

    const/16 v2, 0x102

    const/4 v3, 0x6

    .line 928
    filled-new-array {v3, v2}, [I

    move-result-object v4

    invoke-static {v0, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    iput-object v4, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->limit:[[I

    .line 929
    filled-new-array {v3, v2}, [I

    move-result-object v4

    invoke-static {v0, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[I

    iput-object v4, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->base:[[I

    .line 930
    filled-new-array {v3, v2}, [I

    move-result-object v4

    invoke-static {v0, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->perm:[[I

    new-array v0, v3, [I

    .line 931
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->minLens:[I

    const/16 v0, 0x101

    new-array v0, v0, [I

    .line 933
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->cftab:[I

    new-array v0, v1, [C

    .line 934
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->getAndMoveToFrontDecode_yy:[C

    .line 935
    filled-new-array {v3, v2}, [I

    move-result-object v0

    const-class v1, C

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[C

    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->temp_charArray2d:[[C

    new-array v0, v3, [B

    .line 936
    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->recvDecodingTables_pos:[B

    const v0, 0x186a0

    mul-int p1, p1, v0

    .line 949
    new-array p1, p1, [B

    iput-object p1, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->ll8:[B

    return-void
.end method


# virtual methods
.method final initTT(I)[I
    .locals 2

    .line 961
    iget-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->tt:[I

    if-eqz v0, :cond_0

    .line 967
    array-length v1, v0

    if-ge v1, p1, :cond_1

    .line 968
    :cond_0
    new-array v0, p1, [I

    iput-object v0, p0, Lorg/apache/tools/bzip2/CBZip2InputStream$Data;->tt:[I

    :cond_1
    return-object v0
.end method
